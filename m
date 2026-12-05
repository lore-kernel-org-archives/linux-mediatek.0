Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6C2606A330
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=erE0J2b5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGwrJva3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=; b=erE0J2b5ho2JaF
	rgGmqQWrjmcVcdZl7E0nX3Y5mJhECqu351Xovd6Q5gP/zWZiXLTM+n/W4UbdNVtdOHlMIL79KOgpS
	7RcQNPg/OlooCiQcYeaDugWXTuOe8Htv5p7NmvzpyLbuHGj5fbJOYRo+MJpBk0Y7nLbKGOmk+IU5i
	zGj74CmeBMA1kqH7ZtrcNXJ19oCLNjylGoDy9yoylQY0gVQLERtgGKt6+3F4UoYT7JP83Rc07bVTY
	UwhPG1YdEopXQgZbk2gL/iNwD0tO+yLwNU4ED7e91EUiIsr2tSw2eK9Gojs8KC80doYqop7n3LeKI
	3CBk+LcZCiPnXlXXacFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTH-00000002h11-33cJ;
	Sat, 05 Dec 2026 17:22:51 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTA-00000002gsW-17mZ
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:50 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cd69954c755so1837257a12.3
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491363; x=1797096163; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=AGwrJva30XlH4dKqbnJnM0oeEX731eAmR792hicj3hzY+Frk8kZTrCpSxSwrhK0mFo
         0tgcVxiIxsKcpjaiAM1JTI2uL9gRyJMEu2Ovy9R3usSfjfekStfCzn8Ytas8krsqTHDN
         0gwu1ntlfqBjs4yxfl8jBj2nA0okk/dCCh5Px+NelqwQRCWvvP80ZqgeFxWweKvK6Mrh
         Jgrdppb1i9vlPCt3qa1qt3kOecxT2g2Mdqoq5XLBDNHotHUpjTsR8PdwgkvUOHgJjW8z
         4xYwgv7LGo74aCkMhHSvm0dLBLvF5oRLHM9wiX1ZFwO48Up7fXIiebrKISC570iAEtra
         W67Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491363; x=1797096163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=f3NmPVknoQoH9erhfRnw5IgBhXO6VgALkJ9G8elh5Y2ZYjLLPnbuf75gttwkF6TpM+
         EjavqPWI254v1G4kvjIaAl/n/V5xr/RczZ62bPnFdkKOqD0EI8xebz+5H4Ew5DtdAi83
         iM74lDZ3hw5D4vvZA2YnuPPJgtOcBbFgJrL/E/sRuAW/j/iMUXUdeK1evqPY5vQKTGIr
         mmndk7319AOWNKDpbTviV31wu6OE3AV/BSidlZErP9tQjEI4puiuqnjzE7MZLwMElMeW
         hfIIImM2QKoepaQ+FEKZ4bNNUdhMrfD0wX8gYEr0x/wcmS9WWBlfCdO/LVYptWhhz3uD
         ijSA==
X-Forwarded-Encrypted: i=1; AL+hErF+ufdLxCANcWZk89Vx4l8JY2yOyOU69qy3VeDDQFnT0t6WX9RwvTrKEiwCKxDn49Jq29Xocx42RbOsjg8wyw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHZeyX7W6ZQzLNIbX4FjNVKpl9mV3739uJv6ITY75vA4KB5fW02
	2TPnVKmI2H7BmixxaS82oWZ7d9zQITiTXtpDOlBM8rr714rh9qoXHtJY
X-Gm-Gg: AZFdTZepZnzzXW+OsZt8Q9B9WYe7CsZw3HgBA+Ked4+pVHrtcCo0iuFcYrmC0UHfq9b
	P4S6cbLKmahpUcTssnK35CITNNXouXWsYPBdeWGOONTK+r3yH2PZk4G8XeqJjcUfVmLZgaXosUx
	xtOeTWiEW56SKN4mZXJ5p3UVimFJ2D2hKTGPmyYPEzqj6oAC770uzgAVah3WAPW54CRpIdiquTH
	SyMRB0Qh/Wo8TqS6QZdU2u1JvwqVV8GicRrmObReKuRidgQgGBG/xcXATaaNJHvXpya2demQCw7
	W078a8259R8MaguaEl1D4cP4jAX+B6KUymqHoGVKyVvPs26prL2haLNQ8rU3C7nxyQVez4QUkfH
	v2mgyTXLUsEKn4mA52m5HbmU+Ql3O2foufQliFywp4c7i5uecAh/C9gO3Ze2Fe6hd++pJzRoBox
	ZGccUfGWEFa55U9hsisYdufMZn3hJBrypNIO/8TE4xgss/ivM4PGuS/PItfQiSmznge+Wl0uKcO
	XCwrVX0AnhYCa9ceH5cCRz0glDTI+NrbRChX1S28ZbMnIFNMhgscoPZeRckFD1KiKzuxuKS5UGg
	BngThteIi3D5Nx3IhtFDVubkslu9jngLVsxH9Mcjr2tggqsSANNwR0EAd/p17aTih65EFGoM/+y
	JAri3ywk0DYUHVrmypKdDLyM34R/nnB0gsmII6RFD8QUj
X-Received: by 2002:a17:90a:e18d:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b5e0653237mr5283185a91.18.1796491363304;
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
Date: Sun,  6 Dec 2026 01:21:44 +0800
Message-ID: <20261205172152.3142989-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092244_335044_43E17C58 
X-CRM114-Status: UNSURE (   8.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
WED, and fewer clocks and resets. The binding still requires
mediatek,ethsys and at least two clocks and three resets, and allows
mediatek,wed.

Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
and mediatek,wed for ralink,rt5350-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aa..a7291852bf 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -31,11 +31,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +58,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -442,12 +444,30 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt5350-eth
+            enum:
+              - ralink,rt5350-eth
     then:
       properties:
-        mediatek,wed:
+        mediatek,ethsys: false
+
+        mediatek,wed: false
+    else:
+      properties:
+        clocks:
           minItems: 2
 
+        clock-names:
+          minItems: 2
+
+        resets:
+          minItems: 3
+
+        reset-names:
+          minItems: 3
+
+      required:
+        - mediatek,ethsys
+
 patternProperties:
   "^mac@[0-2]$":
     type: object
@@ -473,7 +493,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 
-- 
2.53.0


