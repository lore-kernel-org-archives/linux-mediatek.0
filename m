Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9EC60A6F4A
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 21:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HQgx2ETK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKLWBsaK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZfQ9lzHIjkbrCmaVfOZ9Sfeww2uA9W4QtGtdfFJ4HEg=; b=HQgx2ETKK843YoBdXxWGuY7wah
	hzJz//H9FxKCHNSf2M9SmybSBGvqQcBMWtEkF0hTaJazBenmoJp2yZl56aegetbM3NtgqtORR7Zy+
	m9gE6Xg35rShI34k/ezFCO/Woj/ninYiGxeGsqsgpSkxNDlu+Y9yTu7oiOO7CdIhKRuMmJ4rtk6xg
	VZ6FQZzd3Q3lWrlr3Fhr5OQ+aY0KjHdHAxk00EUxuaa25plCUtMU0Zb7rIPURmWc4/624VsO4QQsw
	3EBTmRofJvNrSkXS/ianAWXYTNYgNCfQBCytbRajA2AB/h2p+vsMEjHAknHszfikXUhbAf8fKh19S
	xlDHJjkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw6v-0000000F9kx-2gOl;
	Wed, 16 Dec 2026 21:00:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw6h-0000000F9XJ-3WYn;
	Wed, 16 Dec 2026 21:00:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96F1143712;
	Wed, 16 Dec 2026 21:00:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454815;
	b=R0ZGYoZbWLa7kNg0dFHmWSIBLk5hAlyi2M8XRkp2+TC+cYCLzmUGfwjm4s21HaSMxAAv
	 iWeZGiFTscFDicBLZiUMjJ+RW86Vwl60lMWBogFW4REPDnspND4dB0ZDLD6URMqIWogiV
	 otP1xivUUkRZgX5/tkMI1uyWAtawlEWr3plyk28o48sS5AYiW5wN4Ut7XtewOPPt8+wco
	 tQjrUX8qgMePvdZK3+fu4g0EZ5bLTVk/knEYe+hX2o5dk+qZReKvADTDbTrPEg3aJVUQ9
	 eMMDXLKXHDSouz034PqlyE51UlnzeLrpUrSP0h2c5c6JUBAJ88fpa4CoDlLXIFIHLGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454815;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZfQ9lzHIjkbrCmaVfOZ9Sfeww2uA9W4QtGtdfFJ4HEg=;
	b=XufuiwtPuiL9AV7Dd+4ml4zg52zbQ4IBn1P8+vRnH5bar/N6BKNvHomi0zkAqYYA2PSC
	 DnQQ1raEUa7wT4XpCj8e6M33R2Xi3e78rYjG8XKBc5QFM7kDpYCDsKbXANFiHhTGUfeeS
	 a0P40e3h5sdo6fS5/SiyslydmiCORU1x59oJJi9dXAU6sNkWKhXTFR1QRw40+kiln7lL/
	 Ehslquo4YbbPBL3OXAP/4hGIoCk0XieDUnGQDn1dY27mqWRt3/HbQgYwonKesGZxwMY7J
	 BGxuAIDiYiC8Pgime6ascY/K/XGRS8dq9Is1XVLAfOtyk1hCA+44bc9sXU41KHSnsMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8DFA1F01572;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454815;
	bh=ZfQ9lzHIjkbrCmaVfOZ9Sfeww2uA9W4QtGtdfFJ4HEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PKLWBsaKJ+54OqWsKzs8GvK9Ly7EBmtl7OQcwqSZQn6hxoJuH742i6T7zSVaRH5SH
	 pRRJTL+/19iUPXFRmIKt4BPrNkp2Ii8bVVJiCzti3hPBI9AmCbtK6Z05K21lQ9CU15
	 TSbalA2hzyzJtVBmgxik7rNeuFSEQFlX9zqoRR1Hs4/zjeOn2QdLsCX+0hn/1H7cOX
	 qPD529Bge8cvH2jrtZ3XybUzPygloxjSVUdZbG5z68WlX2iHzhebDz5eLWkCe8UF/0
	 QY7TTwmD71LsiFPXRRmBmwoHc+OrnbCsTWEUn2x/YWNd9gMWlNsBQF+HgA7u8Iagox
	 DSL1B20QwaDxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3493A5490A;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:16 +0530
Subject: [PATCH v3 07/16] ASoC: dt-bindings: nxp,tfa9865: Add TFA9873 and
 TFA9874
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aries-audio-v3-7-d756b6ec56c3@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=2283;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=lT/IVhaewGMXQiIrUMINg7eZO/6v0/hnX666oPiuIzU=;
 b=5mzlbuqubRqeIgmLRVkwuMVmWGTmwidpngXupuu+FVAO6GlUMlvgWkeCP+CHqFpIHXX/aq4Zf
 k8UnZ4QsrwIAUKuAJztmi/LntCqKF5bRFiwGr1pCVMmd979HGjLyBhC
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

The TFA9873 and TFA9874 are mono class-D speaker amplifiers of the same
family as the TFA9865, with the same control interface and supplies.

Unlike the TFA9865 ones, their board settings come from an NXP container
file, which firmware-name can name.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/sound/nxp,tfa9865.yaml     | 29 ++++++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml b/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
index ff8fd35d9d10..6a7ccf7cb44d 100644
--- a/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
+++ b/Documentation/devicetree/bindings/sound/nxp,tfa9865.yaml
@@ -4,22 +4,35 @@
 $id: http://devicetree.org/schemas/sound/nxp,tfa9865.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: NXP/Goodix TFA9865 Audio Amplifier
+title: NXP/Goodix TFA9865, TFA9873 and TFA9874 Audio Amplifiers
 
 maintainers:
   - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
 
 description:
-  The TFA9865 is a mono class-D speaker amplifier with an integrated boost
-  converter and voltage/current sensing. It is controlled over I2C and
-  receives audio over I2S/TDM.
+  The TFA9865, TFA9873 and TFA9874 are mono class-D speaker amplifiers with
+  an integrated boost converter and voltage/current sensing, and no on-chip
+  DSP. They are controlled over I2C and receive audio over I2S/TDM. The
+  board specific settings of the TFA9873 and TFA9874 come from an NXP
+  container file.
 
 allOf:
   - $ref: dai-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: nxp,tfa9865
+    then:
+      properties:
+        firmware-name: false
 
 properties:
   compatible:
-    const: nxp,tfa9865
+    enum:
+      - nxp,tfa9865
+      - nxp,tfa9873
+      - nxp,tfa9874
 
   reg:
     maxItems: 1
@@ -33,6 +46,12 @@ properties:
   vddd-supply:
     description: Digital supply (1.8 V)
 
+  firmware-name:
+    maxItems: 1
+    description:
+      Name of the NXP container file holding the board settings, if not
+      tfa98xx.cnt.
+
   '#sound-dai-cells':
     const: 0
 

-- 
2.56.1



