Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB7E60A380D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RTbCqbq+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI108MUw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5G4VsOfJDSbpGSORGt04wywZLInPgEUT+5Q6Se3VXbs=; b=RTbCqbq+46dzpp2BPKEH1hQxmS
	BwdLRv/hdBHJ7iTCi8gwJERpL+uflXrK4H2rl5AQNhWrb57ZSqQXxSbt+N6y5lFHuElEaOeSWupLY
	p+3nGZma+Qpfo0uXmM8X9uveoCS2kO1geYYlPBR+8KFq9awFGmwgYQ/qi9DDi+66dv3Uj28lFXRIr
	1AOL2/vtW/mOiTXRM2tr8Ys/qrIEzM7Xp2+yc42XSlr9xtt9rlI7G5wmgdsNJc/yKlZ6XU+5CIJJp
	AGctutuL8fB4UxnpBnCcJ8ygwLrPIMIwxbdAvEULRRWY1aMyPBIczsdPwECPMBG/Xe38Sc3fm1c83
	4a2kk8Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSv-0000000EGp7-1tjM;
	Wed, 16 Dec 2026 16:02:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSo-0000000EGjt-1yLa;
	Wed, 16 Dec 2026 16:02:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 24B5E40AFC;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436966;
	b=zqMZdCbz7RJzXhXub8NP3mg/GH2Z+yo6su4lOGrzF5DIvYhJsxMc1EYBFjOgRScqqkv2
	 kZHA9k4YflI46HdNUDul1XGGdCV5hIY4CN+oDog19rx9udXEEigd8RDMBUvWdfcJvgWZC
	 QqC85q49W3eSK65EyMKSESAx+tRyk+UoFJ1ZSQ0rj7cfvKPvdKw4K5/EtXmOrsPsWUPkm
	 88EmqCOT8VAdVAlmRl+dmjI+xXNkyh0Rl98uugAGlblXENxubKQjJKUzVbTmH+buPlNfC
	 MCGcU6Aaam5Niekn05LCupVua/AgnFteO69GBIpBHMfAJc3WMGdz/UlfyLNf3KtCUxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5G4VsOfJDSbpGSORGt04wywZLInPgEUT+5Q6Se3VXbs=;
	b=q+HP1Q31luoyctfA/lYXxCc58Wqfj1q6pnOG/tzcGOaPKDmBMAmDNwMHZLDfp7DiISLj
	 t0tjtr6YTulDGhH4uqE75Rkczy5cwb88c4JJKkL8/BSNRmxGfw0sq4jNG0+tmDcy/eoAX
	 OZxi2VH8FzMgoSWWPrRV8HooUIMyMDqpA7E8nDSKKhvntzoO8VRGVmRk517vBiTz2eip2
	 o5jjvlwN742PQeLh2d531vnCdnxyA3RSKUWjK+thcjvxDcpKf8VA4xodRCyMmKjQQEbKR
	 wLc1XvzyZThKkSPP/ufNQUumKvSwp9HjmdjvcrIGMv9ANkqPV9jlyuWGpDP1NFQP+bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90EB61F01568;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436966;
	bh=5G4VsOfJDSbpGSORGt04wywZLInPgEUT+5Q6Se3VXbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YI108MUw6w8pJ4EFvcgx5qmn1ENck2PrsKYs71UDXtKBx0UJawbxBC9wamhRxAfpl
	 o4Pdy8gebGFkFH7Y8hRBQIs3aBkj3WL/H0S7SVdKn3QEHTK6K320sodzJXgcozkQzr
	 5NbQcPo0HD/4FNSCfDrEAf8LAn76yELpBO0DhZfskdiQs5A5v37qfQy4krDRAW7gG0
	 7NTLvdMV5JMmgntbu1kOqX33YvhAFWz3njGU3mXsYt6FYytE7JeuXzwRCohGpeWiJC
	 IaRfXFRCf76lpWFyyfLiWuANodqOSHSnadTo4dJPGxAHYOwLI3U/RqfaBLucA6OncA
	 VG1oKe2fLIZuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AFCD547CD;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:43 +0530
Subject: [PATCH v2 03/14] ASoC: dt-bindings: Add MediaTek MT6983 AFE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-aries-audio-v2-3-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=11761;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=RwLqbk7VlLkkyN2O6xrcYVJB+VjLbSJ3uMKqxttjgok=;
 b=QRumZnAMB9kUFss03hWHyNxMTilewW9coIdO3OY4nVKuV2H9An5ycvFSiHsYfXIDzibIf+W5J
 wcgWKjsJuQiDKkUkcHtnpvspcN8z2PPULbelhoVPAnbVY6OB8fLvJhN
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

The AFE of the MT6983 (Dimensity 9000) is close to the MT8192 one, but
it has no audiosys reset, its bus DCM isn't controlled in infracfg, it
has no infracfg audio clocks, and it has an audio SRAM for its capture
buffers.

Its clock list is the MT8192 one without the two infracfg clocks in the
middle of it (aud_infra_clk and aud_infra_26m_clk), so describe it in
its own schema rather than as a variant of the MT8192 one. The clock
names are kept from MT8192, as the AFE driver is shared with it. The
audio SRAM is referenced with an iram phandle, as in the coda and
tegra-vde bindings.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/sound/mediatek,mt6983-audio.yaml      | 287 +++++++++++++++++++++
 1 file changed, 287 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
new file mode 100644
index 000000000000..dfc3bd16e126
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-audio.yaml
@@ -0,0 +1,287 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/mediatek,mt6983-audio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 AFE PCM controller
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The audio front end of the MediaTek MT6983 (Dimensity 9000), a variant
+  of the MT8192 one. Its registers are in the audsys syscon, the parent
+  node, which also provides the audio clock gates.
+
+properties:
+  compatible:
+    const: mediatek,mt6983-audio
+
+  interrupts:
+    maxItems: 1
+
+  memory-region:
+    description: memory region for audio DMA buffers
+    maxItems: 1
+
+  mediatek,apmixedsys:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the mediatek apmixedsys controller
+
+  mediatek,topckgen:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the mediatek topckgen controller
+
+  power-domains:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AFE clock
+      - description: ADDA DAC clock
+      - description: ADDA DAC pre-distortion clock
+      - description: ADDA ADC clock
+      - description: ADDA6 ADC clock
+      - description: Audio low-jitter 22.5792m clock
+      - description: Audio low-jitter 24.576m clock
+      - description: Audio PLL1 tuner clock
+      - description: Audio PLL2 tuner clock
+      - description: Audio Time-Division Multiplexing interface clock
+      - description: ADDA ADC Sine Generator clock
+      - description: audio Non-LE clock
+      - description: Audio DAC High-Resolution clock
+      - description: Audio High-Resolution ADC clock
+      - description: Audio High-Resolution ADC SineGen clock
+      - description: Audio ADDA6 High-Resolution ADC clock
+      - description: Tertiary ADDA DAC clock
+      - description: Tertiary ADDA DAC pre-distortion clock
+      - description: Tertiary ADDA DAC Sine Generator clock
+      - description: Tertiary ADDA DAC High-Resolution clock
+      - description: Mux for audio clock
+      - description: Mux for audio internal bus clock
+      - description: Mux main divider by 4
+      - description: Primary audio mux
+      - description: Primary audio PLL
+      - description: Secondary audio mux
+      - description: Secondary audio PLL
+      - description: Primary audio en-generator clock
+      - description: Primary PLL divider by 4 for IEC
+      - description: Secondary audio en-generator clock
+      - description: Secondary PLL divider by 4 for IEC
+      - description: Mux selector for I2S port 0
+      - description: Mux selector for I2S port 1
+      - description: Mux selector for I2S port 2
+      - description: Mux selector for I2S port 3
+      - description: Mux selector for I2S port 4
+      - description: Mux selector for I2S port 5
+      - description: Mux selector for I2S port 6
+      - description: Mux selector for I2S port 7
+      - description: Mux selector for I2S port 8
+      - description: Mux selector for I2S port 9
+      - description: APLL1 and APLL2 divider for I2S port 0
+      - description: APLL1 and APLL2 divider for I2S port 1
+      - description: APLL1 and APLL2 divider for I2S port 2
+      - description: APLL1 and APLL2 divider for I2S port 3
+      - description: APLL1 and APLL2 divider for I2S port 4
+      - description: APLL1 and APLL2 divider for IEC
+      - description: APLL1 and APLL2 divider for I2S port 5
+      - description: APLL1 and APLL2 divider for I2S port 6
+      - description: APLL1 and APLL2 divider for I2S port 7
+      - description: APLL1 and APLL2 divider for I2S port 8
+      - description: APLL1 and APLL2 divider for I2S port 9
+      - description: Top mux for audio subsystem
+      - description: 26MHz clock for audio subsystem
+
+  clock-names:
+    items:
+      - const: aud_afe_clk
+      - const: aud_dac_clk
+      - const: aud_dac_predis_clk
+      - const: aud_adc_clk
+      - const: aud_adda6_adc_clk
+      - const: aud_apll22m_clk
+      - const: aud_apll24m_clk
+      - const: aud_apll1_tuner_clk
+      - const: aud_apll2_tuner_clk
+      - const: aud_tdm_clk
+      - const: aud_tml_clk
+      - const: aud_nle
+      - const: aud_dac_hires_clk
+      - const: aud_adc_hires_clk
+      - const: aud_adc_hires_tml
+      - const: aud_adda6_adc_hires_clk
+      - const: aud_3rd_dac_clk
+      - const: aud_3rd_dac_predis_clk
+      - const: aud_3rd_dac_tml
+      - const: aud_3rd_dac_hires_clk
+      - const: top_mux_audio
+      - const: top_mux_audio_int
+      - const: top_mainpll_d4_d4
+      - const: top_mux_aud_1
+      - const: top_apll1_ck
+      - const: top_mux_aud_2
+      - const: top_apll2_ck
+      - const: top_mux_aud_eng1
+      - const: top_apll1_d4
+      - const: top_mux_aud_eng2
+      - const: top_apll2_d4
+      - const: top_i2s0_m_sel
+      - const: top_i2s1_m_sel
+      - const: top_i2s2_m_sel
+      - const: top_i2s3_m_sel
+      - const: top_i2s4_m_sel
+      - const: top_i2s5_m_sel
+      - const: top_i2s6_m_sel
+      - const: top_i2s7_m_sel
+      - const: top_i2s8_m_sel
+      - const: top_i2s9_m_sel
+      - const: top_apll12_div0
+      - const: top_apll12_div1
+      - const: top_apll12_div2
+      - const: top_apll12_div3
+      - const: top_apll12_div4
+      - const: top_apll12_divb
+      - const: top_apll12_div5
+      - const: top_apll12_div6
+      - const: top_apll12_div7
+      - const: top_apll12_div8
+      - const: top_apll12_div9
+      - const: top_mux_audio_h
+      - const: top_clk26m_clk
+
+  iram:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle of the audio SRAM pool, used for the capture buffers.
+
+required:
+  - compatible
+  - interrupts
+  - mediatek,apmixedsys
+  - mediatek,topckgen
+  - power-domains
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    audio-controller {
+        compatible = "mediatek,mt6983-audio";
+        clocks = <&audsys 0>,
+                 <&audsys 7>,
+                 <&audsys 8>,
+                 <&audsys 6>,
+                 <&audsys 18>,
+                 <&audsys 1>,
+                 <&audsys 2>,
+                 <&audsys 4>,
+                 <&audsys 3>,
+                 <&audsys 5>,
+                 <&audsys 9>,
+                 <&audsys 10>,
+                 <&audsys 15>,
+                 <&audsys 16>,
+                 <&audsys 17>,
+                 <&audsys 19>,
+                 <&audsys 22>,
+                 <&audsys 23>,
+                 <&audsys 24>,
+                 <&audsys 25>,
+                 <&topckgen 100>,
+                 <&topckgen 101>,
+                 <&topckgen 12>,
+                 <&topckgen 124>,
+                 <&apmixedsys 6>,
+                 <&topckgen 126>,
+                 <&apmixedsys 7>,
+                 <&topckgen 118>,
+                 <&topckgen 1>,
+                 <&topckgen 119>,
+                 <&topckgen 4>,
+                 <&topckgen 154>,
+                 <&topckgen 155>,
+                 <&topckgen 156>,
+                 <&topckgen 157>,
+                 <&topckgen 158>,
+                 <&topckgen 159>,
+                 <&topckgen 160>,
+                 <&topckgen 161>,
+                 <&topckgen 162>,
+                 <&topckgen 163>,
+                 <&topckgen 164>,
+                 <&topckgen 165>,
+                 <&topckgen 166>,
+                 <&topckgen 167>,
+                 <&topckgen 168>,
+                 <&topckgen 174>,
+                 <&topckgen 169>,
+                 <&topckgen 170>,
+                 <&topckgen 171>,
+                 <&topckgen 172>,
+                 <&topckgen 173>,
+                 <&topckgen 131>,
+                 <&clk26m>;
+        clock-names = "aud_afe_clk",
+                      "aud_dac_clk",
+                      "aud_dac_predis_clk",
+                      "aud_adc_clk",
+                      "aud_adda6_adc_clk",
+                      "aud_apll22m_clk",
+                      "aud_apll24m_clk",
+                      "aud_apll1_tuner_clk",
+                      "aud_apll2_tuner_clk",
+                      "aud_tdm_clk",
+                      "aud_tml_clk",
+                      "aud_nle",
+                      "aud_dac_hires_clk",
+                      "aud_adc_hires_clk",
+                      "aud_adc_hires_tml",
+                      "aud_adda6_adc_hires_clk",
+                      "aud_3rd_dac_clk",
+                      "aud_3rd_dac_predis_clk",
+                      "aud_3rd_dac_tml",
+                      "aud_3rd_dac_hires_clk",
+                      "top_mux_audio",
+                      "top_mux_audio_int",
+                      "top_mainpll_d4_d4",
+                      "top_mux_aud_1",
+                      "top_apll1_ck",
+                      "top_mux_aud_2",
+                      "top_apll2_ck",
+                      "top_mux_aud_eng1",
+                      "top_apll1_d4",
+                      "top_mux_aud_eng2",
+                      "top_apll2_d4",
+                      "top_i2s0_m_sel",
+                      "top_i2s1_m_sel",
+                      "top_i2s2_m_sel",
+                      "top_i2s3_m_sel",
+                      "top_i2s4_m_sel",
+                      "top_i2s5_m_sel",
+                      "top_i2s6_m_sel",
+                      "top_i2s7_m_sel",
+                      "top_i2s8_m_sel",
+                      "top_i2s9_m_sel",
+                      "top_apll12_div0",
+                      "top_apll12_div1",
+                      "top_apll12_div2",
+                      "top_apll12_div3",
+                      "top_apll12_div4",
+                      "top_apll12_divb",
+                      "top_apll12_div5",
+                      "top_apll12_div6",
+                      "top_apll12_div7",
+                      "top_apll12_div8",
+                      "top_apll12_div9",
+                      "top_mux_audio_h",
+                      "top_clk26m_clk";
+        interrupts = <GIC_SPI 448 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&spm 13>;
+        mediatek,apmixedsys = <&apmixedsys>;
+        mediatek,topckgen = <&topckgen>;
+    };

-- 
2.56.1



