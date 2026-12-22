Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCC7606A33E
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 16:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tIZN5Gvc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7hRmlI8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=; b=tIZN5GvcJ5GBXJ
	P3CrxF0hEf9MvwHNoQ/VjrYUtaVTEFa2IRDKwl1ooL3s+9CVlnq2TsKLSHRw78zozcpb2e9Pm0lyR
	ojUlSkN3KC6nznUZtcqNVlJrpexnMGHpPKxZj8JbjF1q+XuIdpuKvVja+SX2kIGmJlxWfjxkn28Nt
	8FQoKDvCXynIWTKI6PavtHP5yKAvG/17T2ubVvBad1gq21pSDGaTFrygmCy3zwaIE182UEgEoa6eg
	smyu79mmQziUnmptZ5k4iANmuKbwQIbdGQtXWfCmPrZ7FKKe0zb/7lMnK0X1H2Hl5qeAbnLgzpiDQ
	EwI9S+VU+ibrMicsHxog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2aM-0000000B2dL-2Vj0;
	Tue, 22 Dec 2026 16:19:34 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Zw-0000000B2C5-3hM8
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 16:19:14 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so8926015e9.1
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956347; x=1798561147; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=G7hRmlI8SxNVM6IMNIH7+1xuHlIw4tC4cw+DUVzlE4WlefTCJ0CkTG2hBQlme6ELp3
         RjOPDhYlZTSwbCpmFfttoyZ4vxMP/D+R6yCih7FWLWKAqitL4fqXclaVjTyJfZdWZxoC
         MCg6SJ0oTgzzWMQhEK/049Mdu9ZA7EY85LHa+9OchmzRChcKF2E7pXQJVT9IJ3VZwRit
         qOEKcXTqZGV49MWTK1MZc2xQmGV9aOLK/KzFixBEXkPdIthp0tSd/sBYv6O/iaqTnBE8
         ANFF/fgXRn3wztWkwKEC1MfjOroUEAeQuVNnf7PRDpNfF6xL9zQXKBwj5GLrXCBJJdxK
         SAbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956347; x=1798561147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXJOOdfOoEmwIK11CkB5SabjagTBNQeegQWMLVGJaGc=;
        b=eEPIbrvSLK54rD1mTjksOt7PLGKtZ8aOF7RRwFatfi4SR7RnIo2uc/bKVId6UyXdFM
         gFj4b0t3JNySh7HPf7zhEtP45JWwCx85nNAY0b5SE8sVlZiaWZY04BkCRhkT37M+0XOu
         7FuOg3Msuor9e3qi5EO4fjMr4g7vgWNC0BvKNuwdd3/UX8v24xtKbdtxCHOWIG+39QUO
         mtRetwF9Q6peA1sgzcOdzAbB4xMZJSecj5X6n4N+RhMzq3CeSFFenYRX/f8THSBG1KQa
         s0pcX5WsgZ9BTe6a/e7R0/9MOPAB3mPT46DugfST99YiZvqlWdAf+5Zs7riLuNyD/8L3
         frMA==
X-Forwarded-Encrypted: i=1; AL+hErFnBB7ZLM8Yw/b36IWdvcjp05/Sk3dD39zV9vQooRcSeuePxWx5AicwL+uUYRYEnHVTsusSNUKw0/GAYmCCGg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHQBqs9Qj1DJ3SsMa2Q5rBrSqOv4WhEy5wXMnVjZ7nkOx/fJoQW
	9qmrQc7/JoLtfmhrikuYCB2/Salt7IcjrC0rUy10S3Cpy+0y30IdLFBr
X-Gm-Gg: AZFdTZfmYgQyjbW/OC8b7QqoHsuoK7hHQUCpTBO6ZNnxoKNa4rCw62hTsScwv929CwR
	3yt8anWo25vMToCsiYiy5LV/Qn3qLzIYb3J1olsGtN/ZWgHX9urJhRLUHt/kUa/MGD+g+NIuBd3
	/j9k0FlREbWsuGLYOxy5H0FwG5LjfLvmdChvGp3axaMQmIzfT0E47OVygxG1MPEAOBd/dRk0lYu
	1CFSpcYzNQU8SCl6/R4G8gWoDo6+aXN1IO456+P8f41Bg6rhZ7UNADD6/Yqmnr4ZTizop+3/eMS
	WbA83d/aafPQqIsNWtdV6OvaMRFZGHUEafK/fZz5UrK+JgSS0O7bt5x1z1HamZtE4AEVGdJuNbe
	UpSB0BmcwF0yY7HbPRXXK5MPjIc0qYvoresz+LoecgSdt0Le3b071bOgxciwryFCe3FDcOPJtKn
	B9/ni6o4zWU10D13O3rSiO1XqVhqp3H4WqZ/ELHxzXWZohNyVqtLGarzI3rfLAwgy/daHD59szL
	8Sn5yF9GgBPwk2+KWiAx7tpSOW74EkRXWPSe7pbVqe/zERuuk3xCgMb+oeayKGQ4hvOckXiOqlJ
	2CsdpzN0aeMfmDCeEy9R/cQY/rmEz55gS9b8IqC63xECMb/gi3QWJAF6CDpPGMPIzu8qfZN/DcH
	c9kOIJs30Bqw46ptEWV6zLtPyfpMpOMNwQF3pF/qfO5DL6A==
X-Received: by 2002:adf:e00e:0:10b0:4ef:959d:e83f with SMTP id ffacd0b85a97d-4f00def1505mr3603482f8f.42.1797956347009;
        Tue, 22 Dec 2026 08:19:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:06 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:07 +0100
Subject: [PATCH net-next v27 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-11-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=811; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=Gz4VjfubrQj+bDC+uHyu/RU0LJYjTfo704Peg5Cy7Bc=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLCONKBfgyhYAt5+zut5i7WbU1nHmHOQRUVe
 3iwTe0afhGJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 18SIB/oDlowPdgRxnmEoTnpGaWrBUkhLN/BQVYMzrHEpxmIHBS4UoeQM8XrYfu+g0EcMDUIEish
 nkkZUrurZqdxuGgsUFpQ8oX379riwr1JDaD1bAqO2jAkvgbbquw4sTAg3eF18cXAYZZvC5GI9bO
 BIzYo6FsnBU1QLv2M0Tt8vLeo3LUvUD8+7m3v5R/aUNrCF1EvVobLtLdpoKowbfl3bjPgb8H0Kf
 MwjN+d8PHVVywiSFvE5YXe03X+wZSkXM7ya/MD66FvmeWn0+TNf0nvzmikuef+DgDtcvVHjEFtG
 4PR1nlPwR/lAZw3MCRq/M7M4tLFm/DA80S6cy5yUFgqJq5nw
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081908_961313_9D6EBD3D 
X-CRM114-Status: UNSURE (   8.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aefdb00f6a61..0e0e1dbf5c3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10038,6 +10038,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>

-- 
2.55.0


