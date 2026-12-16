Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB59606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h4WZYs5y;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=khMSrTjy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EKq6ZD8CEchhiw1FaThwBR/W3KR+EvmhT/wxWiTeCuQ=; b=h4WZYs5yUCq2Qk7Aaf5hq/W6KT
	nIB3L9JDeNOB3Nz5tQuSrJlfKJbbsYnQJkk8+xfPZX7es4zGbBvQVFtXj7bxQpa7SrQviXzDWKy3Z
	9VD5rE7I82MgNkJJdk7pggtMRogndWOpFb6W4o7dWZWuSULUrvLX5ZyDGppnzT7YwCL7ZfXd43G2R
	Hj0bdphD0ZcGEApc7jlNxjKJMubz9J82efeqEeoB+39pcyS4BShBaeZ8Q/eXi5pIX+4oTh71OSKuu
	bp6BWRFGIe3W1RsMt6yjMSCg279qHHM58ADs8Hp754ShUZmiIerr4HsFVKSaHOSkelLCGzFPIKoBt
	1zulUfzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpa8-0000000DyBW-1OjM;
	Wed, 16 Dec 2026 14:02:12 +0000
Received: from mail-24427.protonmail.ch ([109.224.244.27])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpZj-0000000Dy7j-30P5
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 14:02:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429695; x=1797688895;
	bh=EKq6ZD8CEchhiw1FaThwBR/W3KR+EvmhT/wxWiTeCuQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=khMSrTjy9gMtZ0oi8pIk1JrpxBzMFUQ1UD64drppjb/Ofkt7CSrPUreRa/em9cUQf
	 KQEF8KR1/3UPOHgo2pXNa8MjRC11wQcMEjY2pWOaoOjkiZfCymSWtkGWy+r9300/I0
	 xtHp/ZObBLrWRWMBwtYGUk7SwmDcflVmQ7aZPqB9qprFV2FOdeeOl2lNX8j8DRS6xo
	 7Qa+sot/SDj85pa9Vkd1uxdmTn/0AmtoQAwDQywBLAgSDeJ+Yt7SD5MEm9w+GuN50g
	 US8Xl93Z46mudlrnZSEMc4lNDz9qgDx0QgHSh0v03QHuwr5opPazLu5iI1TD3a6srO
	 dVX+L++qQCzXw==
Date: Wed, 16 Dec 2026 14:01:31 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Shunli Wang <shunli.wang@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8183-mt6358: Release optional headset OF node
Message-ID: <11YKocYijlsci1Cnp7Tfn9ctX2TSgpbnDD23riINNvR2L6J_41H7Erzu6jZ2flkWUU52IGqRUy44dQeR0ADCQXwetQvnwy8zARObwhKhbJY=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b87c8350655577cbe46370defe8cf456c19d3133
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060155_468035_EFF62BF0 
X-CRM114-Status: UNSURE (   7.39  )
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

The optional headset codec node is stored in a static DAI link, but the
existing cleanup handles only the platform, EC codec, and HDMI codec
nodes. The headset reference survives both failure and device removal.

Register managed cleanup when the headset node exists, and clear the
static pointer after card teardown. A QEMU KUnit test checks the optional-
node path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 11c0269017b2 ("ASoC: Mediatek: MT8183: Add machine driver with TS3A2=
27")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mt8183/mt8183-mt6358-ts3a227-max98357.c        | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c b/s=
ound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
index e46f832cd60c1632b8c9cfdd459517557eec7314..b460e5d9e7232b37875de9422bb=
6db865eb60c69 100644
--- a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
@@ -695,6 +695,16 @@ static struct snd_soc_aux_dev mt8183_mt6358_ts3a227_ma=
x98357_headset_dev =3D {
 =09.init =3D mt8183_mt6358_ts3a227_max98357_headset_init,
 };
=20
+static void mt8183_ts3a227_put_headset_node(void *data)
+{
+=09struct snd_soc_card *card =3D data;
+
+=09of_node_put(mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node);
+=09mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node =3D NULL;
+=09card->aux_dev =3D NULL;
+=09card->num_aux_devs =3D 0;
+}
+
 static int
 mt8183_mt6358_ts3a227_max98357_dev_probe(struct platform_device *pdev)
 {
@@ -801,6 +811,10 @@ mt8183_mt6358_ts3a227_max98357_dev_probe(struct platfo=
rm_device *pdev)
 =09if (mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node) {
 =09=09card->aux_dev =3D &mt8183_mt6358_ts3a227_max98357_headset_dev;
 =09=09card->num_aux_devs =3D 1;
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09mt8183_ts3a227_put_headset_node, card);
+=09=09if (ret)
+=09=09=09goto out;
 =09}
=20
 =09priv =3D devm_kzalloc_obj(&pdev->dev, *priv);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



