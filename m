Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD389606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IuBOhUKb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzicH9sJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=; b=IuBOhUKbjXmDhk
	kqYMWkIX3aMxd2z+Pl2WevW0y5YoEaMFrreyt5Phz1v+rHACJUZXHcFPVn1Z/R3aNYIuOmtx1r4LY
	vHbkUGwlNphhM3z66zrMw6yh1/aMj2m0uYOniES9XoiKcLFG6AIkub62IC73zlKIJFrS04G/GA4y0
	LFg0cPt4Vecea2o0sxZ1zE39SGubHyXNoMfC5XjUwKBH344OJx6h3Ktbv6W2t/MddiLca86+I3H6P
	NWWA6M8aGuWJH1BiTY9X12UsDojtYI0BaZl3FgfvpxzI3xODx3oOdE0OfNEDulF8+FIa/rsndv00t
	CFxu2lk4J+TnzwqqhRUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTk-00000002hXd-1NXQ;
	Sat, 05 Dec 2026 17:23:20 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTa-00000002hLj-3mIc
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:18 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f046b0adc0so13733125ad.1
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491390; x=1797096190; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=VzicH9sJRwpARzO8CE9N9cu4n3Q+/PrxNNls9IR2OVzWr4rlhTI76VbUxGc/6FTiu1
         vaFZrPFacsetJtBvyuR/nKNdefWiCpejbFZFCQjGpQ7uj9TvIWEYvMTBjN5REU6YbJw+
         Z65QBzFLKyrzTYyfv8v34krV4FzkBf5pgIH7vnTunTDPtSdpUiixrej2yIPcDPsMPCK6
         S7cBsI5t9Pou7kB45wGGYBKqrQ3VoONlk1JRZiTr1U9YdevGX3oKAjLfeqOjJuH8GKME
         6YSuIeg/C/MHEHhJiK1hp9dczEt0pD/6ufAWfxivhBUz1tfjC7Abuc96aQhiCqlNcv7A
         c0hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491390; x=1797096190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=JragnXnCCYrmlsPQwGWOVVjgJg4neQ0231onugNJTT15K8SCURZZeWbXyIm/FosFKd
         L/N3LFMla2ZoKSUPI6rMZkc6eaY4R8/fEgqpCca7TKxeOW8HPcJDNjDzsRnEmx2HhiJy
         gI/XheM7OQ7pockNx7Oo0pc3d+e58SCGrvdcS0EWuc88iWk7rg54SfBrt10+zZ/1+Xl0
         94oPARZa/OK+PHVzwyVuKoK/DTTF97XI4aT1FHfLnDV6m6GzaFj4KrghRlMMAG8U0o30
         Pui4BE+g5jBhn2YKD8R7no7IYLedyPdN08kM4HqenbbmrO+6zNPOu/TZUXJ4LjgKFljF
         tVug==
X-Forwarded-Encrypted: i=1; AL+hErHt/bFIwx2/y8BI1LZJK9GcSjbzZCOUBdI/mv2EuhR2zRzZiZ8x2HDLWhHHLRYiOgZ42UOp7GW//1mYRsvVHA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEoLVXiV1e+mp5daE1HhW+xEhGgDLfFOMupKZr3ApV1JQUPBdBo
	s7Ql2cYKt1XF5/CoQtV6ebKvzPYgGLjo/Y226iqi9N4wAeZYKSwaMqm7
X-Gm-Gg: AZFdTZfNzu7a+B+LsaOESznTQIkXl8Sk7cOfilTxj1/SjoDDOlHHIi1H+c+pdxkQSag
	EYaoQfS6pcJqk2eXjCmOzWXcWmDsNUgDszGcD2vClJSL35PZW1Gpj3y7QdIl4QOc2gkAq/qEvQC
	19mxa7ohjVRLaMRjrmikliM5oLbm7ORGRkIb0zoYhMpZ2A1n7tcd2He9sJ5btetn9H0pYMKSCa7
	8NwRnW153uL+jUquSPD7zQHhG6A9xHjQ5ugjdKa+iVyI2F54thGG9QrgfgeLhnoaO+YUzJiIOa1
	d+AtxNW5tjaOeUt+CR2y9Lc46ExO7NmafqyO0PV/slT2obgtwQ43HruKb57PJa5mzras6KoQ2PA
	VyMwfvyBOEu+DEavshVFk63/EQt8JrOP6xigb+DDBMXDFcfN2r4XFIq+8iRgrN7Xn3s8+G8vY0D
	wI09oxNHxFzrH6bYthhb62VqNDYvPhKgl1W45qvWqHivwvLD/vtuICmQI0R7nntExBGsvSumjMB
	giSwprfAUm/IpC77FyL8nnkdFBsUux6A3ghVLv1RX0lltOV3XBZPqIuHDthmFnks/G1Zox+RwHJ
	6yx8jM2KfCgrrOY3A3mvpQSWSmYZCfc4W/hCwBqa7gOI4VuKscZLeNOJOL2E6uC8f0ytX9GStsP
	gdLbKDDHohGvetwY9w4hhuDxau/tXgz/F5qIBZG6phP8J
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr4969182a91.18.1796491389894;
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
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
Subject: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
Date: Sun,  6 Dec 2026 01:21:49 +0800
Message-ID: <20261205172152.3142989-11-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092311_172838_0401C202 
X-CRM114-Status: UNSURE (   8.58  )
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

The RT2880 frame engine is the one RT3883 has, with a single GMAC. It
also has a single interrupt, clock and reset, and no ethsys syscon or
WED.

Add ralink,rt2880-eth with the RT3883 limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 5c3ec3b3a4..97eb4229de 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt2880-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -445,7 +446,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt3883-eth
+            enum:
+              - ralink,rt2880-eth
+              - ralink,rt3883-eth
     then:
       properties:
         interrupts:
@@ -475,6 +478,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - ralink,rt2880-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0


