Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBF3606A6A1
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 21:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HQkzCjsF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF0n83JR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/472CWETjQmAfUsW+jd2jR31Qne9cepxokPSxJh+AKs=; b=HQkzCjsFCjKlboZjD0N2fSGSoS
	1BB+ZzMypAooC+ou/BE48ZylV0g0Viohz5LUSt7uZJBCgyzpVYt/RMuurQeh8tk+rSrNP2mO+6gEk
	eArTuZLwwZTS6aJLopr13XrlGX3mQVJkKUR3JnC1vY96qE6P3+DP/UQULkANpbVSdLwoyIUK/x1Ul
	8bQlH/lr6J4r2dX4XH6mCHKp/Of9hLaxbnVkkm2QU6JrBtNxoyh34uYRkAqQE8gsmz7ZKXqitCCeC
	LVvak0MJu2tReXyZmeYog8Fqiwxb6f2iUIrlah7FiEk5WYhic1zQTD1iscdgc2au7dVA8kf9yi6/Y
	uk2mOTLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw7P-0000000FACu-2tvR;
	Wed, 16 Dec 2026 21:00:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw6k-0000000F9bi-3KEA;
	Wed, 16 Dec 2026 21:00:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C8A2624FD;
	Wed, 16 Dec 2026 21:00:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454817;
	b=UUehu5+PB8M0szeMUfZF2Ijz3Gb3mdJryOp/GBr6LjhZK4djYGGco2ikBrQwgIepKd4c
	 mP27CBT02XKVaF5dxv+VnOzqS9Yt3raJ3BkKy5zB17bjaV1WBqwlAAer2WP8CoJb2FgQK
	 rIlZdxQNJ/I5688ND6hjTwH39Hs49wvzddHwPdk5zhEtGaG7PN51Ndsv6GLXCR0W/bNGs
	 EGO4lIo8JKo6zgM7WUX+m45TA/mnO1aOhJ1TL9QdxJKtcg9/zDf6m77b6KrQANbf5wLys
	 Qin7jbNcvbo6sEdu3neovjg95Vhj9hcvv0Xvj9kHHywoJq67Yb4Bo+jFA7l5mODlPXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454817;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/472CWETjQmAfUsW+jd2jR31Qne9cepxokPSxJh+AKs=;
	b=LFUPzSaHKEZ06sKjpPEr11qI+QJVvqhV9Po12TDGtffM6DV3Obr3vHduYbOH9WrycOjz
	 Ua8q6eVJwaq53QhCwxQR8FYqNQtB2vJzgq8MxeMepuvSXW6NsJACzdy+lxAVTPhpX9uMk
	 DQEiFpKm/dOZUT6YdZXyqVnVuApt9SuapGv0D23YcDe9OCFgj1d92THwrg7lhvceSte/V
	 MxuoOB3y8zuGYZOOnfmGyyYN8rEMEge1LwzSV2jt7vBXy/zcm+wsFCSV/f3mdEndGmTIa
	 OdO/YDMQn4cfhmexgb/GAJvwdBhZ+c7g/lYUNUhnwVPZLfMViS7Tcd78Uz5kRIV2QrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31A5A1F00936;
	Wed, 16 Dec 2026 21:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454817;
	bh=/472CWETjQmAfUsW+jd2jR31Qne9cepxokPSxJh+AKs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lF0n83JRi+ZjHya0eC2ZWiD9vuMU+3gRXAf+fA2gRE9+Gzi6ANM7mb5YCb/I+wLtI
	 TwshATKeGW+wEzwNd7Wdr61vjPXPyTk5rNwQF/9tEddDjUKTMLFlnno9Oh585g/y5u
	 mfTfJxmVSW151qFA/QutvOcHTspOiVVWY3W5N1+6GSQsUZjgzaKJTRJlYEC26zSlEi
	 v59VvBF8CixI2B4d4uL7Wz0x/JL+DG+pH3/vGnGcUw5rU6EROzIqDBea3tOarpH5Et
	 GOpBGnBLM5RSzEFjpa9y2J8Gqeij6ZnNSae+ZkgPsDcq4inJMjdXoiKitD7tZSEx00
	 ncVR2VEhfsifQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B26B054921;
	Wed, 16 Dec 2026 21:00:15 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:23 +0530
Subject: [PATCH v3 14/16] ASoC: codecs: tfa9865: Get the chip data from the
 match table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aries-audio-v3-14-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=4972;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=hhFGmCKphLzS0CzgxlhfanBkS+ytGlT94pyOgY6Z9YA=;
 b=e2h0YQr9/SyV5PJHKfVEtS9NW4/fCu83jm6AE+LzkrOK7MS3DYX02JEg2fvI2uOcHnycnryQS
 J5zAtDLEC1dDW1+WwfyTT2hIdaiprwAZecFL1Rj3BNlCg70JD9PhzYk
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Move the identification and initialization of the TFA9865 into a
callback, and take it, the regmap configuration and the component and
DAI drivers from the match data, to support more chips of the family.

Devices instantiated from user space match the OF table by name, but
i2c_get_match_data() doesn't find their data: add an I2C device
ID table with the same data.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/codecs/tfa9865.c | 82 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/sound/soc/codecs/tfa9865.c b/sound/soc/codecs/tfa9865.c
index ca1a458e6f65..d86ba7873d8a 100644
--- a/sound/soc/codecs/tfa9865.c
+++ b/sound/soc/codecs/tfa9865.c
@@ -64,6 +64,14 @@ struct tfa9865 {
 	bool unmuted;
 };
 
+struct tfa9865_data {
+	const struct regmap_config *regmap_config;
+	const struct snd_soc_component_driver *component;
+	struct snd_soc_dai_driver *dai;
+	/* identifies the chip and brings it to its initial state */
+	int (*init)(struct tfa9865 *tfa9865, struct device *dev);
+};
+
 /*
  * The amplifier is enabled only while the output path is powered and the
  * stream is unmuted. Enabling it before the I2S clocks run makes it pop.
@@ -322,13 +330,53 @@ static int tfa9865_init(struct tfa9865 *tfa9865)
 	return regmap_set_bits(regmap, TFA9865_SYS_CTRL1, TFA9865_SYS_CTRL1_MANSCONF);
 }
 
+static int tfa9865_b0_setup(struct tfa9865 *tfa9865, struct device *dev)
+{
+	unsigned int val, devrev;
+	int ret;
+
+	ret = regmap_read(tfa9865->regmap, TFA9865_REVISIONNUMBER, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read revision number\n");
+
+	if (FIELD_GET(TFA9865_REVISIONNUMBER_FAM, val) != TFA9865_FAMILY ||
+	    FIELD_GET(TFA9865_REVISIONNUMBER_REV, val) != TFA9865_REVISION)
+		return dev_err_probe(dev, -ENODEV, "unknown revision number %#x\n", val);
+
+	ret = regmap_read(tfa9865->regmap, TFA9865_DEVICE_INFO, &val);
+	if (ret)
+		return ret;
+
+	/* Only the B0 init sequence is known */
+	devrev = FIELD_GET(TFA9865_DEVICE_INFO_DEVREV, val);
+	if (((devrev >> 2) & 0x3) != 1 || (devrev & 0xf0))
+		return dev_err_probe(dev, -ENODEV, "unsupported device revision %#x\n", devrev);
+
+	ret = tfa9865_init(tfa9865);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize\n");
+
+	return 0;
+}
+
+static const struct tfa9865_data tfa9865_data = {
+	.regmap_config = &tfa9865_regmap,
+	.component = &tfa9865_component,
+	.dai = &tfa9865_dai,
+	.init = tfa9865_b0_setup,
+};
+
 static int tfa9865_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
+	const struct tfa9865_data *data;
 	struct tfa9865 *tfa9865;
-	unsigned int val, devrev;
 	int ret;
 
+	data = i2c_get_match_data(i2c);
+	if (!data)
+		return -ENODEV;
+
 	tfa9865 = devm_kzalloc(dev, sizeof(*tfa9865), GFP_KERNEL);
 	if (!tfa9865)
 		return -ENOMEM;
@@ -353,46 +401,36 @@ static int tfa9865_i2c_probe(struct i2c_client *i2c)
 		usleep_range(1000, 2000);
 	}
 
-	tfa9865->regmap = devm_regmap_init_i2c(i2c, &tfa9865_regmap);
+	tfa9865->regmap = devm_regmap_init_i2c(i2c, data->regmap_config);
 	if (IS_ERR(tfa9865->regmap))
 		return PTR_ERR(tfa9865->regmap);
 
-	ret = regmap_read(tfa9865->regmap, TFA9865_REVISIONNUMBER, &val);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to read revision number\n");
-
-	if (FIELD_GET(TFA9865_REVISIONNUMBER_FAM, val) != TFA9865_FAMILY ||
-	    FIELD_GET(TFA9865_REVISIONNUMBER_REV, val) != TFA9865_REVISION)
-		return dev_err_probe(dev, -ENODEV, "unknown revision number %#x\n", val);
-
-	ret = regmap_read(tfa9865->regmap, TFA9865_DEVICE_INFO, &val);
+	ret = data->init(tfa9865, dev);
 	if (ret)
 		return ret;
 
-	/* Only the B0 init sequence is known */
-	devrev = FIELD_GET(TFA9865_DEVICE_INFO_DEVREV, val);
-	if (((devrev >> 2) & 0x3) != 1 || (devrev & 0xf0))
-		return dev_err_probe(dev, -ENODEV, "unsupported device revision %#x\n", devrev);
-
-	ret = tfa9865_init(tfa9865);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to initialize\n");
-
-	return devm_snd_soc_register_component(dev, &tfa9865_component, &tfa9865_dai, 1);
+	return devm_snd_soc_register_component(dev, data->component, data->dai, 1);
 }
 
 static const struct of_device_id tfa9865_of_match[] = {
-	{ .compatible = "nxp,tfa9865" },
+	{ .compatible = "nxp,tfa9865", .data = &tfa9865_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tfa9865_of_match);
 
+static const struct i2c_device_id tfa9865_i2c_id[] = {
+	{ .name = "tfa9865", .driver_data = (kernel_ulong_t)&tfa9865_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, tfa9865_i2c_id);
+
 static struct i2c_driver tfa9865_i2c_driver = {
 	.driver = {
 		.name = "tfa9865",
 		.of_match_table = tfa9865_of_match,
 	},
 	.probe = tfa9865_i2c_probe,
+	.id_table = tfa9865_i2c_id,
 };
 module_i2c_driver(tfa9865_i2c_driver);
 

-- 
2.56.1



