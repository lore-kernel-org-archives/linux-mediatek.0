Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1F4606A335
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qHjqVcV3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3UOgSe+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=; b=qHjqVcV3BpVtpv
	9wfbp4z7bkjM1/3ZPW5ZtPAPhxva5P1irgqF8uYzX5K1hunuSmPlaRkLTYSAGDbWWYOr7OU6Bx1RQ
	5j6PJsqHAH03U5Cosx57jL6R4LXTvU0mFzw73xcktEHMcOQqlq706ZbLDqodWNOwHdLceAiMNHS2R
	4Mw3G6nIRjnFZzWUEUHF/1aWvgsLe8uhBLYToqzsSgi8OCjO7+n4hwx+/EvEyAjHuqVtmE1TRIWaQ
	FmHyQoltdyjSTPWMp2lEQ/kHNtNYqigVHd9iAlM8esM/Ijf56LCas0t9lHRkH5YvauHJnu2cjFita
	uzJw6oBwj0jM36uUDs9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ7D-0000000495p-20md;
	Tue, 29 Dec 2026 15:27:55 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ72-000000048xI-0CEf
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:45 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso55912675e9.3
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 07:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558062; x=1799162862; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
        b=F3UOgSe+J3L+jmTAW+O/gbMLqekiLCNYMv4mY8A3LR7WpM4SxuPH9mW1YsxYKhgD8g
         IGK35TfJfMIAMAjYNPwAb5Jp84qH/6b5qyhJz48GmPTInjw+82K9ni5vtvXkkNjpDIQR
         BM8WkfKHUpgodsC6ObVmk76kGHSJs8vxposkFswsVfw0LwPRKYrE45CnIWXsGjXdXQPl
         ubc1Vt8doOjv4PU+tY5Rjo8HyJZS5jt+igJcqovC3JX8Nu4gpPfRScG30+FlVU9Mq5E3
         v1RiUvY9q6170Q5d4v/VHww1nOEPFbpX/s0blQL3B+BiaqZSit5VGvRerziq2rW3CUDx
         xSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558062; x=1799162862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
        b=nwcfi4Z2Pdy8vVmBtj7DotjcwTkbaEJFdjpHJTKoAJohuyiZNLF4r1cbMCM5DFD8Iu
         66y5jG6DHy1/qEZEILUX743sJSQUcX38y4SukE90t4ym7hTsDE3O7kpjZGqE0J7r5UQA
         Ik5bfHqU4Z0fJog33g3apTOcpRXDD5D5qW4iusvXn55pQKoNq9MS7JBjhhpdIoqlHfps
         ap5frU4f00p1fmiwsMxmazDoSQElcemLzGynKtt/ilzvdl2CNdfC60u1EjYZ95SAxYsr
         lNlqH9C9Wx7UG9gkWWz6NiMyUgcrxftD+GTMVmPQTYuSXiD/2mci1OUyKHA+i03ycsBc
         GLtw==
X-Forwarded-Encrypted: i=1; AL+hErE55iTiZTv1Nre7V2hfJODXWjyBVsc8lZn9hVvgFQNV8fIIbhuvP64MjmSgLBhXfHyanjG4/og0ngUNH3yMdw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGa+Uy7Kwz9KmGVTYW+PZnZ8NfgnnswqSpeKUzkAk2G2lMA8xUg
	yyunL2twvPXlRIa+pRuLnLEU/8I1XlkGHLCZmtQSgMAS69esSn75+azA
X-Gm-Gg: AZFdTZcRAW1ThjEDl2tEckIcxu+NXzkio9HIDqNsrd2aZBboS68Y+TjNxswfcbQrAdW
	4X9duIUDKUOrVL0NreKgrnyGqBq8qpEpAd7lDIiHsXcq+vs4IY3bEll0lTWSZQylVSMp+zgpf/i
	LfBRXw1axBd2Ml53noxbXD8lQPpsDZn9PnmUW8SO55PpsOcopP4Dd/tlTw74+xGL3eD1Zv12Kbd
	UQtqCkjJt02aILT3/x2QY3YiFIMPQ8WuB9X3ABizP3nyVzsMuzj1A7woQrDp9qbYXV0w1wZcrXZ
	IPmWAYHNNHAOyCmboZZkHZ+6Fn2xmnlWFmk2OJAK7gcplBBMiP+nit64AmkrTQ6TyI8eRb9EGXo
	G8eXGa2qYeiRvzS34s7HB63MFMNq4WGTOEZv/UYwrjtpN3ihj5fDmnOk1haf3lWbYhUJuCtAvtO
	U8be8laRJja7OWNqXiCLe99RbqBw7hj6X5l8Lk/t4DDW0CbG7ZCRrDu+K7WJGmnoomI+3rjdkyk
	ZpD6NS4tj7SA6Ub7qD0vEVK8LV2Mrv2ZOZiftePj5jreTb6Bxigb46ajIGBkBvpISnFOR197L12
	XZeAE4roBkH2zMqL8b/zrt3K6ldcUeZKrydbAD89VMKqiN2ed2LOhDg=
X-Received: by 2002:a05:600c:3ba5:b0:4bd:b4f2:261 with SMTP id 5b1f17b1804b1-4bdcf8be6e3mr357445805e9.8.1798558062058;
        Tue, 29 Dec 2026 07:27:42 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:41 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:24 +0100
Subject: [PATCH 4/4] arm64: dts: mediatek: tungsten-smarc: add audio
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-4-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=2354;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=jZ5OHnBLSYaNfS/n77qcFk67ROtV2YIUIY57W4mnsxM=;
 b=JVwrsC6rUXZtB9zEETp3jlnvh/SxEK991Bghs8cKvM1ZWr0WDyv3jeyrHrtv8IkjSKY9xnGMW
 /MKd+4LWbw9DqbZcILsfP51pl0WujwzTVyaDL5yduz/rsWwbwe3x6Ph
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072744_111769_39CEA699 
X-CRM114-Status: GOOD (  12.48  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Tungsten510 and Tungsten700 SMARC modules have a WM8962 codec on
I2S. The codec and audio front-end are already described, but there is no
sound card to tie them together.

Add it, with analog playback and capture through the WM8962 and playback
over HDMI. Capture shares the bit and word clocks of the playback
interface, so set up ETDM2_IN to work with ETDM1_OUT.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   | 50 +++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
index f2ad9265be31..720b573794f4 100644
--- a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
@@ -233,6 +233,9 @@ &adsp {
 
 &afe {
 	memory-region = <&afe_dma_mem>;
+	mediatek,etdm-out1-multi-pin-mode;
+	mediatek,etdm-in2-multi-pin-mode;
+	mediatek,etdm-in2-cowork-source = <2>;
 	status = "okay";
 };
 
@@ -541,9 +544,10 @@ hd3ss3220_out_ep: endpoint {
 };
 
 &i2c_mux_gp_2 {
-	codec@1a {
+	wm8962: codec@1a {
 		compatible = "wlf,wm8962";
 		reg = <0x1a>;
+		#sound-dai-cells = <0>;
 		clocks = <&topckgen CLK_TOP_I2SO1>;
 		AVDD-supply = <&reg_1v8>;
 		CPVDD-supply = <&reg_1v8>;
@@ -851,6 +855,50 @@ &scp_c0 {
 	status = "okay";
 };
 
+&sound {
+	compatible = "mediatek,mt8188-wm8962";
+	model = "tungsten-wm8962";
+	pinctrl-names = "default";
+	pinctrl-0 = <&audio_pins>;
+	audio-routing =
+		"Headphone Jack", "HPOUTL",
+		"Headphone Jack", "HPOUTR",
+		"Ext Spk", "SPKOUTL",
+		"Ext Spk", "SPKOUTR",
+		"Headset Mic", "MICBIAS",
+		"IN1R", "Headset Mic",
+		"IN2R", "Headset Mic",
+		"IN3L", "Headset Mic",
+		"IN3R", "Headset Mic";
+	status = "okay";
+
+	dai-link-0 {
+		link-name = "ETDM1_OUT_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-1 {
+		link-name = "ETDM2_IN_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-2 {
+		link-name = "ETDM3_OUT_BE";
+
+		codec {
+			sound-dai = <&hdmi 0>;
+		};
+	};
+};
+
 &spi0 {
 	pinctrl-0 = <&spi0_pins>;
 	pinctrl-names = "default";

-- 
2.43.0


