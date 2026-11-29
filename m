Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA9C606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 23:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MnVc5tUA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZW4h9lSG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=; b=MnVc5tUA98vzJo
	AdXVeL9GxZYj0S3QHfEyYUqVDcwNrdrLoP4uYofvrmD2yinHi2aCzeclo9wdx0cd/v/e/+lZYJYTH
	Wp7FSR1TD4pMIt9EWReFGZhSELEXOjfQwSvklR3lu9zwyeUPNvp6YQny7a7E1BkeoGLNve5thxhhF
	OV5DXhBS+zWeAv5O4/SBVhEB7iB0FuvEitQ5Psbh89At57loSQwJzHgexLTVvrteM0d6KKbE9wzj6
	FHaoCXY1SaFsFishLT+uVeD+ow2pVmjJYQXdMKeBBG164Q1L0APwgGXKH5IpSvBJ7alUwyVPmHauD
	S9T0d19R6W/9wcFeFBSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXo0D-00000002aLC-1Ava;
	Sun, 29 Nov 2026 23:08:13 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnyn-00000002Zaq-29Pz
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 23:06:47 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5755089f8f.2
        for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 15:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993604; x=1796598404; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=ZW4h9lSGBb/wW8Y5rUXlvQ5sErvEwjnivwyudLwIO5daOjI2zc2Salkjy8n4VS4B0J
         yqyfbZ8pyiYTvONShy7roPnPrI1RLMiyHh1a+uvrOicpgYX7frVsVOwZFqEpio8Vj4Qn
         KhVP6riM2YKXceUhNyI1OYXLX74xKZenLfR/4+PRMlELx38U43LtV/P7UkD2QifRBFE/
         n3YJzSfO949sbia6KYSx6WgsD3/y3iCzozvnhmNL/QVJHXyxG1jWUBOo7DiJWt9IQwHg
         pGsvlp0KUFfLj22wBTji5J3unyavokucJQHDvG2RB/t1bVfZGmKZlcbw0i/pqg/gZCdS
         qtzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993604; x=1796598404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=2Ql6ZfUJ6O6BYn4SRDBwMcUocxfExjJI5DRxC5m+1HDSR/3NeOtzk4w6s5WtcrLMUM
         uIfT+ANono6cZmDGMpRtl971ITWF1qSE939/xw1h4kUdU2ggxtreumJ9YVk4qV9FqCiV
         mSv/NSizsBZzSw3lWqnmMSHiwHkNdQ6KtU++tEoLN7mJ5Z7jI9GHXQVPvgX9WMSRDmCm
         +heWbRgTRHBFjPbzo/DEjchozIN+AjSoJBgP73JdNzAOTEFWgrXzX+pmBMYsuV4njPjC
         o1tN+NFAF99pO/xGCXasKn6QLoRphxokCxYr2EMQKwFY1PcovrzkFwIDMAg0KG00UKYv
         KNxA==
X-Forwarded-Encrypted: i=1; AL+hErHhb9yo4InTT0V64x5Pw7FwilyzIiygCqql7Ag2Hc2KvajEMQ8pPUmItKJpyr9VbTxf74HIgtGLjsJaQtViAw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/Zuq0qmhbtPLgjYrkpDaMYKRjgoAGRz4vD10IKb6RN5qUCN9ml
	6x5l29UzjT/n+Fj1QEdy6fT7EbdhkE/E8oBol/k+UOFiWvzmVQiuvax3
X-Gm-Gg: AZFdTZdnFRPKnjI8EoLL84zuH2u6CDRPp5d1W5ONJkfUmF/r7w07Qm3fY9uKOCx+v5s
	Ocuxt9KfzBoHEv4Yao+wBSolC1Wwet8AsvhUwMraRlNkvoSgf+MBWbljcIWQxnfM1KYghmIQJb3
	Q8L+EMrNU5/v2ICIf0NmG4QU6REOaO6w89h2rdJ+fi7isfVWWliYlpE1EIT3D6h56u4rElMBLDk
	2SYkw4W02fkffHTcJaY7TeHqJ4qyDRMLAh/bSJDtYjlAjNRaSUt9cNXoNHsmNzdW/SiPfkjeyKu
	3uc25BZGDKYX86d4BnJAAvcAYBJgXqKmwXAbirxE2wUX3dZ5fMPHI9ND7ZeQpoznwCMdzK2qnbo
	Phe+SbVArRlx+ziRbzkwNNZAVMDKVEuQ5wxNNu9wojHy8K96Nm+ucjpLSsK7fWLxslXdrnb4qHU
	j6FOKIRKegXxvbpFOGyDM4y48IbEarEbsEyg+/CpLPX2tyEEfmUBfUv/CYwBWzIESO2xh0AviT9
	HdxVNom08nE/4CaJVviIWuLSSfsN7TswmHB6u6ZZIO+oK+vyzohBL9lpeGnGBAW57Lar15jXwzF
	CaiV2yeVn8EtrMIy1wZshsBu53yWdRUPgb0eNneSpqXXjRMu5X6Col7LgvST6jZti6jyLYihmg9
	kiYlH6Yv1xlyquZxoZw==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr64069584f8f.54.1795993603832;
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v23 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Mon, 30 Nov 2026 00:05:41 +0100
Message-ID: <20261129230558.612526-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_150645_599397_FC537D63 
X-CRM114-Status: UNSURE (   9.53  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index 68d5736ca3cc..835f789b49d8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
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


