Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D984D606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h3qrw85T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVgtmx2y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uzwnvfDNCA87WBHC/y5fsek7TY1QzT9Q4T6YArb3uBY=; b=h3qrw85T6xOtcg
	jSkGSq98/ckoFjVg8b9EyrVHrOZn57ASu8HJ+sjFggBdETQIkYMaZOO0eMIvScDzlWa9+w/Q1YcmJ
	Y5KRdjqM2NBt5DluTolhX2zdQTal/ld8Fq1W5dH0Y0FWDm+CfGNCkUm0+v+U1oGE3RNyX3JLVCzgK
	DTqI0V6+hXDxiDLKj28GXdKi8PiL0ciycHm4UPeb585TfDlBzF10nLi4epVUZsne9bAIObcxOdsVu
	iH9JXNQ4GrIl/uOM0St+czeUAbo48y7uEab4nJ6a0hze+ZoYnFaAid6Xhlhuld3tRrJ/WYaHVhldQ
	aCg8xHiIG4rJo95binpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcIJ-00000007yUt-24DM;
	Mon, 21 Dec 2026 12:15:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcGx-00000007y7k-2MOS;
	Mon, 21 Dec 2026 12:13:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0075561E89;
	Mon, 21 Dec 2026 12:13:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=OL/JS7MyhBRwjGrkNLCQP6NZvTAd8hIe6icWAhwwU2R3bHqqCOB0m9aXjNMnhR+fdkmR
	 NPkJU9EruXLLGVHP22rlpJ+Efwi1e8TYd4kiPLecfSInc6ylWp+2oxhV1rZz8OkwtQuA6
	 wV62d5OmQdwKjYl7+FswOiXgOhiw15JnLFeiTo12quZhvsr7FSPeCq64VPVGuVoE/wTva
	 WO5wVXm5VZY1cyPoaCvEWO8UUDDIGZxa+kw65FBCvV9YNMSuUrVDIC00uL9g8nrXgHlpD
	 cGQpuTsW023lPWdxnswbiT0AIxhldg/Gc5EXJhkhaw1q1/HXBk3UMXWtjjME8hRCsLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uzwnvfDNCA87WBHC/y5fsek7TY1QzT9Q4T6YArb3uBY=;
	b=MvQiSTz1y7gnai5dx1VLaxbQgHI6KgM9e//ToM8XLZaWVCWWGb8j4TRL7w7ojCV3q8Um
	 0nx5iazBgNh8yvxHuUIGYVx85l6s3Yo5lvTqFnarJpY50d+f3voRovbs8COe4WabMIC7y
	 POYRkkoJsFkvDOPBAYcH6a6MxqxxrgSZtkZagrZuBB2ueqOyZAnpbd6sKJzcAzdYQX5oy
	 Qc8t/Xcnay7rgXfCDFi+hLxC7iQvYC3Zy2mIFhqOfP3YmDU+Iv6l6m21tge0ce2Wa0Jyj
	 Mq47XlVDjn/gUtfTYww7DmTdSZr5BcMcSwBiRopN+rgdBHT12PPUQaPVeo+RlgTP1sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BE561F000D9;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=uzwnvfDNCA87WBHC/y5fsek7TY1QzT9Q4T6YArb3uBY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KVgtmx2yLUVQwfNI7ECYB8zLO1dLDr08em7dIwei6/6eDa17VNdzh83WYpRNCtZlI
	 rlGIRemN3Hwc39NUYBMGVyBaun87YmoQK6C1dAWDEoPJ8L00szyy3eHFK0f3JK3Kqk
	 V7ZsOK6F0lL0lYFrH0XSKAPnn4SyBgm4Of4GXE7kOV5LNYrs34sWnjz3IymMV9fsgD
	 CLukBXatvu+jvhZFAZTQ6F5YfO/9Bd4DTovIESWBU7NDv8XnXFppuWLl3hExibGJf2
	 CGzAyAERLDdz1TkAPfOlSzlt2v77veiYWD+eTP54IRqPcmmIS2SvoNfgqu0Gb3VPeI
	 wYIhqzMbv+YnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 759C85623A;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:38 +0000
Subject: [PATCH v2 5/5] thermal/drivers/mediatek: Add MT6797 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-mt6797-thermal-support-v2-5-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=4526;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=mTXhvIcMDxPFr8dwWjtpDNObabZ7nx++B4KtFAyQ21M=;
 b=t6KBnBQqhFmQLMlGP1MbrPOozIjpC3pn4yFu3836wyFX8SMQNtb/95roeQNXFkdaT81WOm6dT
 sGktTkbM7OhAWLGN3Ob3FULhVpsYipkWA/GU/fKz0ozEPhpVd0ZLIhC
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

The mt6797 includes 4 thermal sensors for CPU, GPU, CCI and overall SoC
temperature measurements and uses v1.5 formula for temperature
conversion.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
[bengris32: set msr_sample to TEMP_MSRCTL0_2_OF_4_SAMPLES]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 98 +++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 2a1ddb94ef37..b68e92865158 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -240,6 +240,30 @@ enum mtk_thermal_version {
 /* The calibration coefficient of sensor  */
 #define MT2712_CALIBRATION	165
 
+/* MT6797 thermal sensors */
+#define MT6797_TS1	0
+#define MT6797_TS2	1
+#define MT6797_TS3	2
+#define MT6797_TS4	3
+
+/* AUXADC channel 11 is used for the temperature sensors */
+#define MT6797_TEMP_AUXADC_CHANNEL	11
+
+/* The total number of temperature sensors in the MT6797 */
+#define MT6797_NUM_SENSORS		4
+
+/* The number of banks in the MT6797 */
+#define MT6797_NUM_ZONES		6
+
+/* The number of sensing points per bank */
+#define MT6797_NUM_SENSORS_PER_ZONE	4
+
+/* The number of controller in the MT6797 */
+#define MT6797_NUM_CONTROLLER		1
+
+/* The calibration coefficient of sensor */
+#define MT6797_CALIBRATION		1663
+
 #define MT7622_TEMP_AUXADC_CHANNEL	11
 #define MT7622_NUM_SENSORS		1
 #define MT7622_NUM_ZONES		1
@@ -450,6 +474,31 @@ static const int mt2712_vts_index[MT2712_NUM_SENSORS] = {
 	VTS1, VTS2, VTS3, VTS4
 };
 
+/* MT6797 thermal sensor data */
+static const int mt6797_bank_data[MT6797_NUM_ZONES][2] = {
+	{ MT6797_TS1 },
+	{ MT6797_TS4 },
+	{ MT6797_TS2, MT6797_TS3 },
+	{ MT6797_TS2 },
+	{ MT6797_TS2 },
+	{ MT6797_TS2 },
+};
+
+static const int mt6797_msr[MT6797_NUM_SENSORS_PER_ZONE] = {
+	TEMP_MSR0, TEMP_MSR1, TEMP_MSR2, TEMP_MSR3
+};
+
+static const int mt6797_adcpnp[MT6797_NUM_SENSORS_PER_ZONE] = {
+	TEMP_ADCPNP0, TEMP_ADCPNP1, TEMP_ADCPNP2, TEMP_ADCPNP3
+};
+
+static const int mt6797_mux_values[MT6797_NUM_SENSORS] = { 0, 1, 2, 3 };
+static const int mt6797_tc_offset[MT6797_NUM_CONTROLLER] = { 0x0, };
+
+static const int mt6797_vts_index[MT6797_NUM_SENSORS] = {
+	VTS1, VTS2, VTS3, VTS4
+};
+
 /* MT7622 thermal sensor data */
 static const int mt7622_bank_data[MT7622_NUM_SENSORS] = { MT7622_TS1, };
 static const int mt7622_msr[MT7622_NUM_SENSORS_PER_ZONE] = { TEMP_MSR0, };
@@ -623,6 +672,51 @@ static const struct mtk_thermal_data mt2712_thermal_data = {
 	.version = MTK_THERMAL_V1,
 };
 
+/*
+ * The MT6797 thermal controller has six banks. Each bank can read up to
+ * four temperature sensors simultaneously. It has a total of 4
+ * temperature sensors used across its banks.
+ */
+static const struct mtk_thermal_data mt6797_thermal_data = {
+	.auxadc_channel = MT6797_TEMP_AUXADC_CHANNEL,
+	.num_banks = MT6797_NUM_ZONES,
+	.num_sensors = MT6797_NUM_SENSORS,
+	.vts_index = mt6797_vts_index,
+	.cali_val = MT6797_CALIBRATION,
+	.num_controller = MT6797_NUM_CONTROLLER,
+	.controller_offset = mt6797_tc_offset,
+	.need_switch_bank = true,
+	.bank_data = {
+		{
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[0],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[1],
+		}, {
+			.num_sensors = 2,
+			.sensors = mt6797_bank_data[2],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[3],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[4],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[5],
+		},
+	},
+	.msr = mt6797_msr,
+	.adcpnp = mt6797_adcpnp,
+	.sensor_mux_values = mt6797_mux_values,
+	.version = MTK_THERMAL_V1_5,
+	.apmixed_buffer_ctl_reg = APMIXED_SYS_TS_CON1,
+	.apmixed_buffer_ctl_mask = (u32)~GENMASK(5, 4),
+	.apmixed_buffer_ctl_set = 0,
+	.msr_sample = TEMP_MSRCTL0_2_OF_4_SAMPLES,
+};
+
 /*
  * MT7622 have only one sensing point which uses AUXADC Channel 11 for raw data
  * access.
@@ -1224,6 +1318,10 @@ static const struct of_device_id mtk_thermal_of_match[] = {
 		.compatible = "mediatek,mt2712-thermal",
 		.data = (void *)&mt2712_thermal_data,
 	},
+	{
+		.compatible = "mediatek,mt6797-thermal",
+		.data = (void *)&mt6797_thermal_data,
+	},
 	{
 		.compatible = "mediatek,mt7622-thermal",
 		.data = (void *)&mt7622_thermal_data,

-- 
2.56.1



