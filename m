Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82CB606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R9VE/k9T;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=igKsmd0U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mxx0yRsbOn9wK7/IwUkCH3YtCIAWu+XBf0N4VvIYyfI=; b=R9VE/k9ThuBVKYqnHyb17xHoMO
	P9I9Uv4+/7Hbw24T9rn5A1rtyPgIgDNSEcNViLrwIJiG3dqCL2W+uvVbTsDoKMp5J0mF1qZ8zjDw6
	ZM2hLfEA0vM0JAl9Pc9+9JRarp+S3hLHGIw5qrENmq1/0aD8kBlFX/YUiq6H249rwyNj0lrakG/fA
	eYuXq+SXUP3mRg53VcBpq/WUiWhoZNZ/V2VH02zskpxQ4FKR/DZy4ikJ5X7oAwN4vGo1TUXMSuLnu
	MQ5eOGV43s5s+d2bsLD/3Wa2V5J6oXwuXGkgGwXt52v3xPIexPWzNo9kvp8/WLPfC9v8ChfiThgVg
	5GTOY42A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpcI-0000000Dyxr-18FP;
	Wed, 16 Dec 2026 14:04:26 +0000
Received: from mail-10699.protonmail.ch ([79.135.106.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpc3-0000000DykZ-31in
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 14:04:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429839; x=1797689039;
	bh=mxx0yRsbOn9wK7/IwUkCH3YtCIAWu+XBf0N4VvIYyfI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=igKsmd0Ur1hpNT2PlByl1RcYSPhulMDerVnpvIooL07u3NsJymceRcp2byM2hA5ty
	 XLodj5UNy3mZlE2O70uZgjxnVigZi0oPlk2xrL9jvDds/03R0RBtIy9UkCpSQBeyKS
	 CLDqVvD007TC23sbhVqscYHIqDKoTSh23D7ucFtVhlteXab6fXqK9R3XW6eNOdkafP
	 8plEKIrZUjvDQXMTbOtt2LajVenSlCDRdnr7n/Syp8FbYtKYKC0aipiUmxCq5ZEOpH
	 TixvJDrNN2sfcbKZNBYAaCU1F/csyvrom1Cy6TL+nGxfdQFv67jgHMWRuQrCi+CpNk
	 53EAFm88iHu2A==
Date: Wed, 16 Dec 2026 14:03:56 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, PC Liao <pc.liao@mediatek.com>, Koro Chen <koro.chen@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8173-rt5650-rt5514: Release DAI OF nodes after card teardown
Message-ID: <BxreRdTVRgIV79ZZVs4oImaGNAN65DmsJ0VbpZdyfULsGo_ppboZG7N_4kTu9vpGMRq4yl2ZbOMab5DKAw-FBE8xFRxA_Hpv9PO6VVvC8Mo=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 49ae889862f9b045679a2ca397315ceaade6e377
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060411_975359_57EC0E68 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT8173 RT5650/RT5514 machine driver retains codec OF nodes and
releases the platform node too early for the card's DAI links. Failure and
device removal do not return all references.

Register managed cleanup before card registration, release the nodes after
card teardown, and clear static pointers. A QEMU KUnit test checks the
node puts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0c71367d3511 ("ASoC: mediatek: Add machine driver for rt5650 rt5514 =
codec")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mediatek/mt8173/mt8173-rt5650-rt5514.c    | 53 ++++++++++++++-----
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c b/sound/soc/m=
ediatek/mt8173/mt8173-rt5650-rt5514.c
index dc063d85e62ff03b29194a68518b443365a98b6a..fb05bdeff0b357ddb2331ceb935=
2c2fc003cf170 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
@@ -184,11 +184,30 @@ static struct snd_soc_card mt8173_rt5650_rt5514_card =
=3D {
 =09.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_rt5514_routes),
 };
=20
+static void mt8173_rt5514_put_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i, j;
+
+=09for_each_card_prelinks(&mt8173_rt5650_rt5514_card, i, dai_link) {
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09=09for (j =3D 0; j < dai_link->num_codecs; j++)
+=09=09=09if (dai_link->codecs[j].of_node =3D=3D data)
+=09=09=09=09dai_link->codecs[j].of_node =3D NULL;
+=09}
+=09if (mt8173_rt5650_rt5514_codec_conf[0].dlc.of_node =3D=3D data)
+=09=09mt8173_rt5650_rt5514_codec_conf[0].dlc.of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int mt8173_rt5650_rt5514_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card =3D &mt8173_rt5650_rt5514_card;
 =09struct device_node *platform_node;
 =09struct snd_soc_dai_link *dai_link;
+=09struct snd_soc_dai_link_component *codecs =3D
+=09=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs;
 =09int i, ret;
=20
 =09platform_node =3D of_parse_phandle(pdev->dev.of_node,
@@ -197,6 +216,10 @@ static int mt8173_rt5650_rt5514_dev_probe(struct platf=
orm_device *pdev)
 =09=09dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5514_put_node,
+=09=09=09=09       platform_node);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09if (dai_link->platforms->name)
@@ -204,32 +227,34 @@ static int mt8173_rt5650_rt5514_dev_probe(struct plat=
form_device *pdev)
 =09=09dai_link->platforms->of_node =3D platform_node;
 =09}
=20
-=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node =3D
+=09codecs[0].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 0);
-=09if (!mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node) {
+=09if (!codecs[0].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto out;
+=09=09return -EINVAL;
 =09}
-=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node =3D
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5514_put_node,
+=09=09=09=09       codecs[0].of_node);
+=09if (ret)
+=09=09return ret;
+=09codecs[1].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 1);
-=09if (!mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node) {
+=09if (!codecs[1].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto out;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5514_put_node,
+=09=09=09=09       codecs[1].of_node);
+=09if (ret)
+=09=09return ret;
 =09mt8173_rt5650_rt5514_codec_conf[0].dlc.of_node =3D
-=09=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node;
+=09=09codecs[1].of_node;
=20
 =09card->dev =3D &pdev->dev;
=20
-=09ret =3D devm_snd_soc_register_card(&pdev->dev, card);
-
-out:
-=09of_node_put(platform_node);
-=09return ret;
+=09return devm_snd_soc_register_card(&pdev->dev, card);
 }
=20
 static const struct of_device_id mt8173_rt5650_rt5514_dt_match[] =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



