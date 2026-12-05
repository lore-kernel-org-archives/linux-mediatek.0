Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38089606A33F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7mpIHc+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZojH/MVU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=; b=d7mpIHc+qWuAs8
	I2tVUtgmCbXZUKD1HrnoDN/MMrAIh0PqzkjieGTr6N9CziUioIkwT6q7jeEIEDwH3Pv9wy/ZyidM1
	k0H8H0nEc8JwXT9l0xxWUHhhKnb55gyS3iENc0WI+as5U6D0Smvb3GDDzaJaYJtOQBZVMtA1aSxbn
	Om5AVV3CkqduzT5CmI/w6/9Kusrc9vT+zSWWW+sUNBd1CPbJ23AU3Mi9CHOM9MyPzr4M5hVx5oELY
	YBTmiJGnlE2i+CbuCzSDfyc9FqP3zop+gGpyjLLmlDjX+ujMgk2bVP+WFB6WzcAalWY5B1rfXHa7V
	NIff7DS8l0jxzvPafZEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTH-00000002h1L-3g94;
	Sat, 05 Dec 2026 17:22:51 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTF-00000002gwx-26Ob
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:50 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1395355a91.3
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491368; x=1797096168; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=ZojH/MVUqx1P0sFCnNs8UNEkMegynkaZ/EHmeQBWiq+PgfoRKP6fLTAvv03HJjf1Vv
         xRB0HvXjPAezcIu6FOdc8JpgjJF392J3Z3G+ZemKPsRSN63xz1g7kjyGUquKCKuJfb9G
         u4ZmalA9JHsniMSoMbdUcuu83ygzC5Vf/DTUNoIL6fsVfY4SV0Ki7w1RmMdHlpRAN8pr
         nfgGJ/Jcej/gol6x4RqIFQZxUmjaIaqCroMMeaGFg/dhdKN38TeE44wdep64REBwFJ0k
         LOUk5Bfcz+YiL1iTS2VHrsMNFPeip2bXuQqxKd9AXETY7YVahEsUI11UFSek7fTZVcYP
         U+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491368; x=1797096168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=0k5Zlbvw8ooIiOLZajPWrN8qjy8Wwvdsh7MLhpfyRgXpMMBhGgjZdAPmCk52FeIBw0
         tgJf4BVN6FSHtPA/RYfU98ACJpS4AZDhfOM7u2CqgyX/1ATi3jobqRp/cxiGcS/d1SF+
         KnbGsNiCI0D380unnlOm+JGdNOf9SYw0rJg1Eg+BfLlKugn0As4fRC/TIPdtqQ03Gc7o
         qf5/NXOIdbwVQf1cVfImKgRi1Z2HxDJY7vtPeB/tXEkr/x5NawG/Z4k7urqvFT65GeXX
         N2/VlrVftD3Xe26XLKU+nuZAsuPwvD8esJKVTwZ24NxvOTCQ2Z3M0aGXwHn51JNPo09O
         tkQg==
X-Forwarded-Encrypted: i=1; AL+hErHBOKQZORtw1VLgJvv7uJVKfcIm/OqYEG/a0eHig8ZVbHEYbF00Il2z+4Yqc5OfLmL3ZABa3Vt4gLHNtHBX2Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uF2A6sz6r13zat6YzN39qBZc3uD9hAD1WJoF9bpSYK7NN5GuRLC
	qdtPQ8AU7nqqihcKr4s4MQNHTpnBPsmqw79/ClMm5wAKQUdqZy82Pm8P
X-Gm-Gg: AZFdTZcC1KKm2MvuNW0Cnrg1WMH7IuWENSB4seZKZhCxDBrbqwngcea/Yb+apG6CzUO
	qIH84bpuC8EPHo8gbAXnfCbnsmQ5ZzikcUlWyauGPfCoHoZwcEEmvNw2otOHH28DqkF+hHlosMS
	TwQNm9zMqgDKvMhkS2IsLYYywcgsVpEob4gbdAj9qte8x2VuRIoO9ZRlSTDu3r9rY6XVvDYeWpY
	tJEfKKk8zF1jiLJJ6QJ084A5TCRQ69HHPMf0Le2eB9JedqqHZjkbfAGifygzV7YG4+/xMlLkKM/
	cCYoLizQ5jHi5uoLajVV5FLnm87W81steoxFTdRMkzvN1kzGC+izKZYMRxxKg9NNOawjYxLnZrH
	ufIxP28XSQZm0YdiBZZW7g3BMzLxfQfYNmRGACAT30rEam+I9AdYuyhTlsrYYX42hiGkVdKlRMO
	RJqYQXfZ9BYO/TzSEPOe64tuccLX1dc6qiWDalc4yL0yojjvvjOT08ScKp4SYA89xY8X2TIUNhX
	Q559XZVTd3Cfq9RD5EJltQPXUqcKiL1gvBINjz3qI4CR3nie47yaXXfbZnURyLYqxklE1VV1zDk
	osi5lSWRUMsz6eDthheauj4J9kOIPAbwhZPOqjZ3ZGieQ1uPkCEpG1uN6+57QrKCXPKKcrCb5cd
	LFNZahtuZWQvPrsxbvyP1pvAk/Axr2BDvLo2DXCPQWm0l
X-Received: by 2002:a17:90b:4a06:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b5e063ed41mr5536825a91.23.1796491368537;
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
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
Subject: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add ralink,rt3883-eth
Date: Sun,  6 Dec 2026 01:21:45 +0800
Message-ID: <20261205172152.3142989-7-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092249_584801_614E4813 
X-CRM114-Status: UNSURE (   7.57  )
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

The RT3883 frame engine is the older Ralink one. It has a single
interrupt, clock and reset, and like the rt5350 one, no ethsys syscon
and no WED.

Add ralink,rt3883-eth to the Ralink compatibles, with these limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index a7291852bf..5c3ec3b3a4 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt3883-eth
       - ralink,rt5350-eth
 
   reg:
@@ -440,11 +441,41 @@ allOf:
         mediatek,wed:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ralink,rt3883-eth
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+
+        interrupt-names:
+          maxItems: 1
+
+        clocks:
+          maxItems: 1
+
+        clock-names:
+          items:
+            - const: fe
+
+        resets:
+          maxItems: 1
+
+        reset-names:
+          maxItems: 1
+
+      required:
+        - resets
+
   - if:
       properties:
         compatible:
           contains:
             enum:
+              - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
       properties:
-- 
2.53.0


