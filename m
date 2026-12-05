Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5431A606A33D
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbiBLXY6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GsK05Gt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=; b=cbiBLXY6xjcj6+
	PErfF3YJ7tMTlf9m8DPb2HwI7hQVes85TQaV5tX2uRWV5YFtz81vo+EN70UrE2eas5RNLg9E21/di
	yflHCb8hVzHM63NUxwnPudNxjVwP7F3qQWuGESaQ7ZjelDEyCDMPuUQ6QrBOCkhA5g5+wnXYE6xED
	LHrZpS7/NoiuirZ5e0FeEFcGFArE3sDpl6ZiRtH/SHpXb3PHwV7JMf0tdwVnlIhlPfG3HUretpiEC
	GIH7xBaBH/Eo5dFzExkE+IaWhysjPUcarrPEu7f78vC9tRlymF74WpGI6HuUTeWwPAD+Rf5xEajhv
	a3MTBSFym38YJwvg7u6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTq-00000002hex-3jbZ;
	Sat, 05 Dec 2026 17:23:26 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTl-00000002hYS-11uP
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:26 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1128052a91.0
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491400; x=1797096200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=0GsK05GtehmPbZ1tneTkWrZ04lIIxtevpnXYObzFjdlH5wmWU1W+zCwHp1e3cQ0cUu
         lF8TQ/NgJ+YaBxcNklkREUbPn6rxt1tTX1zYYrjO95TESt24gGUbLCPWhOYu7ZPEcZdU
         YAqpkyy6Mh7fCrMclnl3CUt4SuN0bzekgOHZ5C+JHw3di6S2yUFrmRggYT39RGCN9RZZ
         V6Ja48xiLxbWi2wGIuws8+6kTxYpKMUwrhLPKlm4dPM7HrzZydKhjguCGXzxQi5t5iGJ
         ruGR75dyWSrd6ZQQvFQNbFWzObrEBKFUV8zm96dieSHMzgQVvYf5cq9aI/4oO17speXv
         /hAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491400; x=1797096200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=oXelzuw/3DpnymQHDw+ssU8N7rE3hrCGrrHytH0GqqQ78hUxYmLNp6DHZonnjwqLLg
         ifIc3B2kBLoQUo9kdYmsDCXMlMErE/pvRrCJGRm/oeCrSlbKhBvArL6ZRy1dxYk2D49u
         S2bVvKV72z4epgB5/W3osDuK57YzbHFpWDe+SCMzCeZgbZTREl7rlG+8WRUsuRPiQMno
         WBYoKnpfl1HjJQzJwnxabHjDDuNaYUTRxSSk/6BHzBXcf92e1P8MD6uvJMJirZML5foM
         2N2jyNBN5FtzkAC3guOpkR0716Dr2YVvQK1JFrl3Q+8j6n2moCTf9R7/6PMC7Vgs8aLc
         RXxQ==
X-Forwarded-Encrypted: i=1; AL+hErFzmthVjngIK3aWrpT1nTXlWNnhoMd3t3wYroRHJM+wwknT89IoH1JIVwtGs55D2n35/OLSX3x12/xiiV8z/w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFIl1u8W0LPBRg7O7d4E0Q0Mfmpq/FbglgZZwDVlEW5Kf6pknw5
	T9fRW4NL6MPz/fdTLqkvHE9n/gfkbWcoEdjgVlFNNJe2hl82TmKkQ/0w
X-Gm-Gg: AZFdTZfC0NSm3CjWEY382w2QAgvaIG4X58/9jV4HDkubLWOzs4QHnYoA8RTseSwtVNA
	0+AhYqnYdORrMjEMo+ejvcyGwP+stuDLXZgunh+FcZWkTCZxXOOiIYVs7yPQxICZdTjWlZhPPOS
	UgLxvuxxLNc5TE4B2PQxPRu+3qUPndD1jEHUNU6M5QeMHhIh3yZvCF0V01t70n6yf0Iy4h7sEqz
	O1R/OcOyX8iC27Je7GO4N9zFXBRnaBUMwUFpC9BnQ0WRXoj417mRcmffxTl4Y2esVKP5x0dJzKf
	U7R+XZAu6tbsvx5Fo/kguHPcECKPrYGRGRHd7zrc2XRJDc9VDRMtmGOjzYFl5Ozi/Y5ScO6Tz1t
	9j80OgzBQWagHzZPBYA0NbDoHFVfR9jHf9uzDgAiKhKmsMfgjF0dRCK/Ulr61WX+8ETWGZQJrRd
	c5KdOlHXlySi/geWJPFpdo5f5XEYcjKFblxoo2/yKV1QCiVp02cojGJZWLQDuqfW4BRz+WcxqgO
	QImE9NO9KrQWmWdf3pm/CDWXl6extlbdoG6HRggSBDSZ57OLrZX1CEHdk2HuNkDuZWchXq2vr/4
	eAaNqe+owqzT1Es51Jf73wtCpCG3Q2jTrXF2lEomgTEIerhPykpj7Bm4jbucd+xBVbHB2cMGrh4
	yOTD4370KAgQbeP3oGmw9XwepBJEUtBtuUb5ogdJJP3fkwMBJg7J0n+QRAQkif2mFLMw=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr5361194a91.18.1796491400206;
        Sat, 05 Dec 2026 09:23:20 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:19 -0800 (PST)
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
Subject: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
Date: Sun,  6 Dec 2026 01:21:51 +0800
Message-ID: <20261205172152.3142989-13-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092321_321872_8E039348 
X-CRM114-Status: UNSURE (   8.00  )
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to the embedded switch. Like RT3883, it has
a single interrupt, clock and reset, and no ethsys syscon or WED.

Add ralink,rt3050-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 97eb4229de..ff228da558 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -26,6 +26,7 @@ properties:
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
       - ralink,rt2880-eth
+      - ralink,rt3050-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -448,6 +449,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
     then:
       properties:
@@ -479,6 +481,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0


