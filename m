Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608BE606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k7DB5z1j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1iY6bo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xCTdpqqu7IlfVKPnylA/kxT4h+4590njRNEbQTTHFmE=; b=k7DB5z1jzy4CidyABvRwoOLYtI
	vkCAaAJM/Pe/gwZoOalvLAFaXbvivyrT4UfDzzsCrRG14tYW4tftkGRFdH4yleAg02YiGuTG2mtKq
	uoldGUPqaIXBieQFxjCqwJNWsbW8JUKSCWNkQCiO3u+Ak7p8oEfZahEzirxO3m/WVJyHdJpX7p/53
	hrxwTUpUN0BA27DuMhKOTzSJOlVwoETawV/KLPlG69Xe4MSwu6d41YAd/SXQUZ3OD9lI6GLzhsQxm
	NUYPw6Qf9a2fj4PnlYq73y3h38IDluPnoMy0K4VdjjHFXLquAZt8RHSaT0+l6UHkeAuWxo3G+ssrF
	25keyy/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf6v-00000004IRt-1ps9;
	Sun, 13 Dec 2026 08:39:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2n-00000004CG3-383N;
	Sun, 13 Dec 2026 08:34:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C517450B2;
	Sun, 13 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150897;
	b=gIWRQuWoyLEga3cO9Rfacb9DzoPTRz1Z0AgIve3fkDavs7ceKIlZ/3zoaBo5SgDy/u+X
	 jJjx/0H0xzDxxVsVcOz5KZ+8u9qVipHfz3JVqQHix5bYz+aH8zFi9NrUEEk7puMx9pdWr
	 vRkTSXhDGfbh3uKm5Oj5mSAW4g7Xf1PzQ6RI2/C7UY6GlPhhK3h2WkcZro2ZZanP+Mhbp
	 Q8xJvAdqYenzuyfe0jIQQIRrAb/pP9C79gNzYQ/QDBNICbXKtjRltmf5+DVQNW7h2FIIw
	 IdCLj7iMW792YkAX9ZDGppA27/wZ/VCquaQaKJyoR8uUEakc8EHnSVHG5XiTKx2iK/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xCTdpqqu7IlfVKPnylA/kxT4h+4590njRNEbQTTHFmE=;
	b=nMwcBTiondZ1ecUEqXI9eRaIMSp9taDVwdMFgF6rzoNrfq0USA2n2slkLQvP5j3qgHts
	 zbGSP30BwPqnv5rW+u5gTvdFjCKt9ieLmKrh4t4AHWm0/2ZuCaz1jT/FJ0rF3s+a/OJry
	 09JPou1YssptHEtSwnP+NRXyhA1fV4WyA0CRks5r3jeNnavNDYuBUz6EamZM6d1BPSK2M
	 AaNUCbVD2cKnpnruYJ56pUhNa+bVhNrM+cGBMMqpec1YwfNs3lAwglc7KF2GZqmr/Gdwt
	 uUH/p7/ai+DC1nAZZhmO5WFN3gnZkbmIR0dnt2W9lP6ezTx2E2V3vE27+lDmB01VPOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A81B81F01801;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150897;
	bh=xCTdpqqu7IlfVKPnylA/kxT4h+4590njRNEbQTTHFmE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V1iY6bo02psGAITGj44Ol/tTrKMiOku+UgT/ILgj2i++8L+oT4MPgoUqFF7eaqM/F
	 zWyue98AU+AmUpt6aa/U45EM3dDMBqAVQahWNNpLuR6npRl0eQ/v72FQu3fPqQMmv6
	 l1jyYsH5/dgp+OdSCD2rpQJT1CZjqKO8D5dukMg5PG7t51azF26JJcA/YcOipvrmqa
	 uLpXXaUfYDUGSjXMXHmhVSJ6TMr+tzoWU1Ol9Skbhaqi4Nd9N/BszxHF6btP2sOTNX
	 odesncmwpBScxpE3BVD4Fs77nsIVvOu02AYztYw6IlxLp/211lC7SD4E4tGwKAGfY3
	 FfRzcydr54aTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34EE5533A5;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:48 +0530
Subject: [PATCH 04/11] dt-bindings: sound: Add MediaTek MT6983 sound card
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-audio-v1-4-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
In-Reply-To: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=3388;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Gf4AkNsJXHM/L2Gws66iPYJLT1zyoF6jb1XzUoH5SzA=;
 b=/IypeN2TKp7qthOyfZwzA7PHsz3cF1AAMa2dzPh7ROz4Qhv+sSmi5FY0xFWcN8k9RAgdrethd
 FiIA4tzb8dxBQHierADiMvThUm06aoRM/VAXDzAy0hgC0XDNJOABHxA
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the sound card of MT6983 (Dimensity 9000) boards with speaker
amplifiers on the enhanced TDM output and analog microphones on an
MT6338 codec.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/sound/mediatek,mt6983-sound.yaml      | 108 +++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
new file mode 100644
index 000000000000..f0451496d1a4
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt6983-sound.yaml
@@ -0,0 +1,108 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/mediatek,mt6983-sound.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 ASoC sound card
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  Sound card of MediaTek Dimensity 9000 (MT6983) boards with speaker
+  amplifiers on the enhanced TDM output, and analog microphones on an
+  MT6338 codec.
+
+allOf:
+  - $ref: sound-card-common.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6983-sound
+
+  mediatek,platform:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The phandle of the MT6983 AFE.
+
+patternProperties:
+  "^dai-link-[0-9]+$":
+    type: object
+    description:
+      Container for dai-link level properties and CODEC sub-nodes.
+
+    properties:
+      link-name:
+        description:
+          Name of the back end dai-link whose parameters this node updates.
+        enum:
+          - ADDA_IN_BE
+          - ETDM_OUT_BE
+
+      codec:
+        description: Holds the codec DAIs of the link.
+        type: object
+        additionalProperties: false
+        properties:
+          sound-dai:
+            minItems: 1
+            maxItems: 4
+        required:
+          - sound-dai
+
+      dai-format:
+        description: Audio format.
+        enum:
+          - i2s
+          - right_j
+          - left_j
+          - dsp_a
+          - dsp_b
+
+      mediatek,clk-provider:
+        $ref: /schemas/types.yaml#/definitions/string
+        description: Indicates the dai-link clock master.
+        enum:
+          - cpu
+          - codec
+
+    additionalProperties: false
+
+    required:
+      - link-name
+      - codec
+
+required:
+  - compatible
+  - mediatek,platform
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    sound {
+        compatible = "mediatek,mt6983-sound";
+        model = "OnePlus-Pad";
+        mediatek,platform = <&afe>;
+        audio-routing = "Speakers", "Speaker 34 Speaker",
+                        "Speakers", "Speaker 35 Speaker",
+                        "AIN0", "Internal Mic";
+
+        dai-link-0 {
+            link-name = "ETDM_OUT_BE";
+            dai-format = "dsp_a";
+            mediatek,clk-provider = "cpu";
+
+            codec {
+                sound-dai = <&speaker_amp_34>, <&speaker_amp_35>;
+            };
+        };
+
+        dai-link-1 {
+            link-name = "ADDA_IN_BE";
+
+            codec {
+                sound-dai = <&audio_codec>;
+            };
+        };
+    };

-- 
2.56.1



