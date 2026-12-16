Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3020606A336
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SQu3sn+X;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Flza2DiG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=G4Md5xvc4kRaasmy9ub0RIVwYI0tXH4D3JXA0D+HYSQ=; b=SQu3sn+XlYkUm+jQ6md5AlVG/z
	ksrGwGDs8h0CtpRkfMjd9geNaoDPHz0GR3eMwUkad/pI1qFtETQQbjBATnCJHGaoys7Y9PA4jA9tr
	z0SJkHDi3ZqAfCBW6KDEAqJx22ta/3e6ybcmUF93HBA6ceDum376jKAfaselZcqSyzFHvD/VCkQ+T
	jT8WYDcWdPmHbPN2UZbdgsp1rT+KMep3tdlyk4qyZIDKyfAe++8YvDsO3BOHKr5B1eL+rNOjdW8JQ
	72p8p7qsIVS1dQglyvQcj1Eq2FskFDIAvPawluw70g1rpQDE8ihYsWqwj6d8FpGJ5kbNGCxhqUy99
	GJ0KS/2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpch-0000000DzCA-2Bs7;
	Wed, 16 Dec 2026 14:04:51 +0000
Received: from mail-43166.protonmail.ch ([185.70.43.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpcd-0000000DzAH-2bzj;
	Wed, 16 Dec 2026 14:04:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429875; x=1797689075;
	bh=G4Md5xvc4kRaasmy9ub0RIVwYI0tXH4D3JXA0D+HYSQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Flza2DiG1MKYFtZHp6a5jJu/KvWV555g5E2Hk06OR1Qc+0NgsSqYjTZB/3f/jA8Yr
	 BnHVgQWHb0NkQh/B5i/Rd2W5HJkvSkj/iEbMdZCrjkJxvhTwZFKqmhHhHToPWwjtaL
	 gQjut+8C3eVFsFgmwgjYtl3wTdW5dxYFG8lo+jcMh+oBo59bi7P7eehJxVXmvm6HRr
	 NIsLqeuHuPssKm1A5YD5ApmvySyZcRQ9o/4CRJarFie7XBH8DqUH56K6V3uWJooWOA
	 QsYgnJKu3Ojh4WGf/hT2uqnvw/eEZE9/4iRiYw3qwJ/DvR5s0MKgQAcJlG4saqz6UP
	 w6T2NGQcEsuGA==
Date: Wed, 16 Dec 2026 14:04:31 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Koro Chen <koro.chen@mediatek.com>, Nicolas Boichat <drinkcat@chromium.org>, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH] ASoC: mediatek: mt8173-rt5650-rt5676: Release DAI OF nodes after card teardown
Message-ID: <re-opTOhy2SxkvmYtsDJWIlrEflBb4AzfRbfx4g3YiBIfmeZ2UnlK9s0Aeug5Njjr6Vv3OEvJeWhCTpYXOnfxCFKIznPb4EdJC-Pu4In6-M=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 054972205d84c5e43f04ebbd1f04117fe717a306
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060449_120247_1B16D1EB 
X-CRM114-Status: GOOD (  10.10  )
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

The MT8173 RT5650/RT5676 machine driver retains three codec OF nodes and
releases the platform node before card teardown. Failure and device
removal do not balance the references.

Register managed cleanup before card registration, release the nodes after
teardown, and clear static pointers. A QEMU KUnit test checks the node
puts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 662e8d917f68 ("ASoC: mediatek: Add machine driver for rt5650 rt5676 =
codec")
Fixes: c0133e3b0265 ("ASoC: mediatek: Add HDMI dai-links in the mt8173-rt56=
50-rt5676 machine driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mediatek/mt8173/mt8173-rt5650-rt5676.c    | 69 +++++++++++++------
 1 file changed, 49 insertions(+), 20 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c b/sound/soc/m=
ediatek/mt8173/mt8173-rt5650-rt5676.c
index a1ba5df87e1e8931d6f5b20a510c25420759f908..d158589e502b714af3a7ca689b8=
aab20cf92ec44 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
@@ -240,11 +240,32 @@ static struct snd_soc_card mt8173_rt5650_rt5676_card =
=3D {
 =09.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_rt5676_routes),
 };
=20
+static void mt8173_rt5676_put_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i, j;
+
+=09for_each_card_prelinks(&mt8173_rt5650_rt5676_card, i, dai_link) {
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09=09for (j =3D 0; j < dai_link->num_codecs; j++)
+=09=09=09if (dai_link->codecs[j].of_node =3D=3D data)
+=09=09=09=09dai_link->codecs[j].of_node =3D NULL;
+=09}
+=09if (mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D=3D data)
+=09=09mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int mt8173_rt5650_rt5676_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card =3D &mt8173_rt5650_rt5676_card;
 =09struct device_node *platform_node;
 =09struct snd_soc_dai_link *dai_link;
+=09struct snd_soc_dai_link_component *codecs =3D
+=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs;
+=09struct snd_soc_dai_link_component *hdmi_codec =3D
+=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_HDMI_I2S].codecs;
 =09int i, ret;
=20
 =09platform_node =3D of_parse_phandle(pdev->dev.of_node,
@@ -253,6 +274,10 @@ static int mt8173_rt5650_rt5676_dev_probe(struct platf=
orm_device *pdev)
 =09=09dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       platform_node);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09if (dai_link->platforms->name)
@@ -260,46 +285,50 @@ static int mt8173_rt5650_rt5676_dev_probe(struct plat=
form_device *pdev)
 =09=09dai_link->platforms->of_node =3D platform_node;
 =09}
=20
-=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node =3D
+=09codecs[0].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 0);
-=09if (!mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node) {
+=09if (!codecs[0].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_node;
+=09=09return -EINVAL;
 =09}
-=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node =3D
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       codecs[0].of_node);
+=09if (ret)
+=09=09return ret;
+=09codecs[1].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 1);
-=09if (!mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node) {
+=09if (!codecs[1].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_node;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       codecs[1].of_node);
+=09if (ret)
+=09=09return ret;
 =09mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D
-=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node;
+=09=09codecs[1].of_node;
=20
 =09mt8173_rt5650_rt5676_dais[DAI_LINK_INTERCODEC].codecs->of_node =3D
-=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node;
+=09=09codecs[1].of_node;
=20
-=09mt8173_rt5650_rt5676_dais[DAI_LINK_HDMI_I2S].codecs->of_node =3D
+=09hdmi_codec->of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 2);
-=09if (!mt8173_rt5650_rt5676_dais[DAI_LINK_HDMI_I2S].codecs->of_node) {
+=09if (!hdmi_codec->of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_node;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       hdmi_codec->of_node);
+=09if (ret)
+=09=09return ret;
=20
 =09card->dev =3D &pdev->dev;
=20
-=09ret =3D devm_snd_soc_register_card(&pdev->dev, card);
-
-put_node:
-=09of_node_put(platform_node);
-=09return ret;
+=09return devm_snd_soc_register_card(&pdev->dev, card);
 }
-
 static const struct of_device_id mt8173_rt5650_rt5676_dt_match[] =3D {
 =09{ .compatible =3D "mediatek,mt8173-rt5650-rt5676", },
 =09{ }

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



