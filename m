Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F4B606A333
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CEz9D+zt;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7kj2qbwmvbe3vepyw4ofebrvca.protonmail2 header.b=SGt0GgeP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UtJAWljFjUBCkc8rAz1RJBiXGn5YLhAyw3rczGcvnr8=; b=CEz9D+ztkrTyOFe1M/iwBLQ9dN
	cjxYZ1VUbeaCTk+ypFsGlDXnQlyOue+oNo1TOh8pC3t2j9lSStIvg8vOpUgbjQYTg1ekycNcjpdos
	vsE6IZ8jyhxOiPr7g6JSH+W9DwiMwqpqIFNC4rOM5kIEiyWIXRxO2CfeMmFaq7AEhM6Rfriaou4Vu
	eDOLSAjChpjX1Jmij1MGmhNwfM6/K2UyejMoLANQHJfUphueU+PTfgwfDNL3f9Sojy1vhXPFgX5ob
	kcwH/oDgVD+JFQzlnGAUZm3yegh4OJOeq57dzM0kq+gQI0HNEhQ06H+Y0A4MHksKi6p+NeSuwTG75
	WFMvukVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpYc-0000000Dxno-3iZQ;
	Wed, 16 Dec 2026 14:00:38 +0000
Received: from mail-24426.protonmail.ch ([109.224.244.26])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpYZ-0000000DxmF-2pMe
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 14:00:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=7kj2qbwmvbe3vepyw4ofebrvca.protonmail2; t=1797429623;
	x=1797688823; bh=UtJAWljFjUBCkc8rAz1RJBiXGn5YLhAyw3rczGcvnr8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SGt0GgePERlfsOk/wAoo0S5U8O/ZgGi1DrY9PPLF/n/jUJFuf3aHKDDDTWRvrDYm1
	 45UdK03HcJn4iGeXTaD91CUIIWtPHfLCqlcZu8qKT9cFv/Gds3CKm1w6tQqo7WOfCo
	 zZKFa1C7wG0G4JSfA7uElozkcuAMKsEWKg5gizmLNdzJ50E24QhMk88QH76SfqY/ph
	 gGjW/sXn1007qG1Z7fBvVeoPz0OBt/BxDQy83YJK33O5u5JN1XlP0DNQA3BNLOjfRY
	 tPQzuif1sNBVHvl1PBNxQnx5yP7bO0GUCvFW6zLvMgQGvT6Xiobw+CUUS/6eyVQsdn
	 sKf6V9AlmaBUA==
Date: Wed, 16 Dec 2026 14:00:09 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Nicolas Boichat <drinkcat@chromium.org>, Koro Chen <koro.chen@mediatek.com>, PC Liao <pc.liao@mediatek.com>, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH] ASoC: mediatek: mt8173-rt5650: Release DAI OF nodes after card teardown
Message-ID: <5GL5JrYTBpKMkCKuuVDYSA0ZmQNJEP5boc-ZyvpSBUPWMIIaUpnVGD8MOtB7jSHJrNPrhMFHW0y4v6gRizDmI4heOsQ9E6i6oR52KxbVqO4=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 4afd003e142300fe5a047204a22925bade57308c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060035_861106_4A81AD7F 
X-CRM114-Status: UNSURE (   8.95  )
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

The MT8173 machine driver retains two codec OF nodes and releases its
platform node before the registered card finishes using it. Registration
failure and device removal can therefore leave references or shorten their
lifetime.

Register managed cleanup before card registration, return the nodes after
card teardown, and clear the static DAI link pointers. A QEMU KUnit test
checks the cleanup order.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0f83f9296d5c ("ASoC: mediatek: Add machine driver for ALC5650 codec"=
)
Fixes: 97e1145a416e ("ASoC: mediatek: Add HDMI dai-links to the mt8173-rt56=
50 machine driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8173/mt8173-rt5650.c | 36 +++++++++++++++++++----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650.c b/sound/soc/mediatek=
/mt8173/mt8173-rt5650.c
index 8c5096482520aeb1875cd36936be9819727691bc..9ed9484e325eb59cab161558cd2=
afa193d1891e0 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650.c
@@ -262,6 +262,21 @@ static struct snd_soc_card mt8173_rt5650_card =3D {
 =09.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_routes),
 };
=20
+static void mt8173_rt5650_put_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i, j;
+
+=09for_each_card_prelinks(&mt8173_rt5650_card, i, dai_link) {
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09=09for (j =3D 0; j < dai_link->num_codecs; j++)
+=09=09=09if (dai_link->codecs[j].of_node =3D=3D data)
+=09=09=09=09dai_link->codecs[j].of_node =3D NULL;
+=09}
+=09of_node_put(data);
+}
+
 static int mt8173_rt5650_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card =3D &mt8173_rt5650_card;
@@ -277,6 +292,10 @@ static int mt8173_rt5650_dev_probe(struct platform_dev=
ice *pdev)
 =09=09dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5650_put_node,
+=09=09=09=09       platform_node);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09if (dai_link->platforms->name)
@@ -290,8 +309,12 @@ static int mt8173_rt5650_dev_probe(struct platform_dev=
ice *pdev)
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
 =09=09ret =3D -EINVAL;
-=09=09goto put_platform_node;
+=09=09goto err;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5650_put_node,
+=09=09=09=09       mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[0].of_nod=
e);
+=09if (ret)
+=09=09goto err;
 =09mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node =3D
 =09=09mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node;
=20
@@ -303,7 +326,7 @@ static int mt8173_rt5650_dev_probe(struct platform_devi=
ce *pdev)
 =09=09=09dev_err(&pdev->dev,
 =09=09=09=09"%s codec_capture_dai name fail %d\n",
 =09=09=09=09__func__, ret);
-=09=09=09goto put_platform_node;
+=09=09=09goto err;
 =09=09}
 =09=09mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[1].dai_name =3D
 =09=09=09codec_capture_dai;
@@ -326,14 +349,17 @@ static int mt8173_rt5650_dev_probe(struct platform_de=
vice *pdev)
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
 =09=09ret =3D -EINVAL;
-=09=09goto put_platform_node;
+=09=09goto err;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5650_put_node,
+=09=09=09=09       mt8173_rt5650_dais[DAI_LINK_HDMI_I2S].codecs->of_node);
+=09if (ret)
+=09=09goto err;
 =09card->dev =3D &pdev->dev;
=20
 =09ret =3D devm_snd_soc_register_card(&pdev->dev, card);
=20
-put_platform_node:
-=09of_node_put(platform_node);
+err:
 =09return ret;
 }
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



