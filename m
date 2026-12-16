Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A07606A332
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 21:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+Ri8fkt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFRD4FPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ohzG6g6ihQV6PRheYgTzIg/PLTQa3zBg5DxC2w/a/HA=; b=P+Ri8fktQjddpT5a73BuaZ4tLA
	oRb1pWBQIlkED64n/4dbVD6CzgwB0VBw9YleWZQfnMUifquqbKzkGULaNcEvE6vHUgq5CV9A0VcLp
	/Ds+yzOyEMHJsrVSr4sGvvkW4L+xCwdvpU+m9v+XNT4Kd3JWOWaNOeDIJ0SKbNgM2RfsP/ZoQAAN9
	U0HdGrzzEORBG1lBH4jf4OTmpezAMCWVHqF5Eic8NsMMx97gLMM8zjuF0SGqpp65djRjLB0m02oFl
	CXBA8ihNfSDbuMcOzEoyXIj9hIavV/OPo2OfobvZUiwDZgNYpTdgJ7HeziznWkUMXO+jgsrq0U6dv
	OVpBKmxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw79-0000000F9tU-1hHD;
	Wed, 16 Dec 2026 21:00:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw6i-0000000F9XK-0WkU;
	Wed, 16 Dec 2026 21:00:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F6E262361;
	Wed, 16 Dec 2026 21:00:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454815;
	b=fm+JIQBHsByjiOqhplRzko8PaazMu2jzhDIPLvlXUyPqpItl/a0nJFTIe35RiTAMFwOl
	 +3kJK/h9fOFJDJE57hOPOBVarH+vDjRK9zWS/XDkACHxr07YZWjSpBrwnRCtuO3dr+ldU
	 42FkDchpYrK5c9B4CiLxfW/PQHERNofeiTpRnYgs+kTibLIMftatVtcA9fwrpzk+wSkcy
	 BOQlQ54Q4txaAzAdsCCzT/uvf97UTp7WR6UB/scZWK69JIUQsgSZkm/aqJFzNdc5WhbQt
	 nZOHM9ekfllpXMFZO/2LzNfBSNdWTZtSFNaPZlSinMB77OTO40AJ9bCNu3dPHNA03Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454815;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ohzG6g6ihQV6PRheYgTzIg/PLTQa3zBg5DxC2w/a/HA=;
	b=S9yrsSw//YtEde/8DKhYq2J0UdyncT35FcyAU25JSEZE48ES/6UDJylqPSceQKIoEVfl
	 Tjs+7bqZMIhQD+txj8bLQ54I5wKagw7Na0RU1ktY7WKO/R9bJSvzmGdyQ6s4ICTNyesLW
	 00QX1aA3q8zjwUmAcyZRM+OrGldFcs2qDlbUtP6mCr5fXUGGtfyjZMuvvZVr15rxNFN9q
	 +68F/L8rYDdhNWFFn7vtqmW6uai1pLUIzHSa1sBKcjpUp5EHlhYVnq2Td8pzYNS+jHFER
	 pG0/SLI98inS2CuO8qC8nQ+jXz1PPmEPPfvYjLFCwEi5k95PYTY7IRkNGILbs9nWRNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 625141F01562;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454815;
	bh=ohzG6g6ihQV6PRheYgTzIg/PLTQa3zBg5DxC2w/a/HA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eFRD4FPdWyecfNQJDyq/Ika3w+QziEGCx0IgpRKdUa9M1dGcDtgCR94mOBFihcwb+
	 nAEsyNFqoNUFNhb0cm15oVihdKt1IzU0f6quuSabSfq1ZemgjdpnUh2FmMgddb6SoC
	 TX1dmxS7UcBPLEe+vZONZA6yvHJgWyo4ZslmFFSm5tL8J350Q4AbtgK2J2JRYsz5l/
	 pdala4EsOlxi8XR1k+EeSfSR99O3edajd0davPNwgWHbNdxbjVJKfTc/liCzz7rwg6
	 uRwDNspUY+/Ms8cGMRp2aCxmY47E8jcf5eA+rY3r44R3Vz4oEGEE5MvySNn4ANoIkA
	 hFH/h9a8JENGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E42C154907;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:15 +0530
Subject: [PATCH v3 06/16] ASoC: dt-bindings: Add MediaTek MT6338
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aries-audio-v3-6-d756b6ec56c3@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=2144;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ma2eZQIcVmGrZxdl+bemrL3fMZWkht9OP9dtWkDng1I=;
 b=S4xQ+TQt6SIwsEP9SBe3OvF7KNJlZ9C7U/mt6S/WdYLrzD7BlmsGmc0mD0scXeuzD65QvZXpo
 Qp7XR7HbbYyB2HR5ubUOyt9mUSOACZKRMItLWxNBOZcrBiyn4WKwZQw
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

Add the MT6338 audio codec found on MT6983 (Dimensity 9000) boards. It
is controlled over I2C, and returns its analog microphone inputs to the
AFE of the SoC over MTKAIF.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/sound/mediatek,mt6338.yaml | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml
new file mode 100644
index 000000000000..f60da7e199d2
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6338.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/mediatek,mt6338.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6338 Audio Codec
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The MT6338 is an audio codec controlled over I2C, found on boards with
+  the MediaTek Dimensity 9000 (MT6983). Its analog microphone inputs are
+  returned to the AFE of the SoC over the MTKAIF interface.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6338
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: 26 MHz audio reference clock
+
+  '#sound-dai-cells':
+    const: 0
+
+  mediatek,micbias0-microvolt:
+    description: Output voltage of microphone bias 0.
+    enum: [1700000, 1800000, 1900000, 2000000,
+           2100000, 2500000, 2600000, 2700000]
+    default: 1700000
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#sound-dai-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        audio-codec@6b {
+            compatible = "mediatek,mt6338";
+            reg = <0x6b>;
+            clocks = <&audio_xo>;
+            #sound-dai-cells = <0>;
+            mediatek,micbias0-microvolt = <2700000>;
+        };
+    };

-- 
2.56.1



