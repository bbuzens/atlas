"""Tests d'exemple : l'un échoue volontairement pour vérifier la remontée des échecs dans le rapport JUnit."""


def inc(x):
    return x + 1


def test_inc():
    assert inc(3) == 4


def test_echec_volontaire():
    assert inc(3) == 5
