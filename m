Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C05C606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 13:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ny8lGUPk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll/0cplE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=; b=Ny8lGUPkgUe7CM
	ZyC04pg3eY+DPnGcm5bTz695FQRtQrfK+e+Tfatgj9I5XlQwsc0Bokz6Z++OE+h5HEol3zDF8zdW/
	6uk632eDUuxZzgn2K6mKIo7Vl7F7xGnXbIzcI0b79drZx0zrEe70hiyz/FdkWAllpg+exaa2EFC06
	TCwDpCt7MuRwH6KB/xTlzXAu5xOJhCc5VkW0T5FZBd+q+f4xa46ALLTItuCAmczgDcjrXPaFhKNt/
	Yh7xtilhFmMo3WoF42aOitMkYPxur53ugxxdGkPl2oVChsFm6hHMbpATwIpDeHgIVLXmRW57Q3fmZ
	/w5yHiDpUBJ3hjLUEMag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavbv-000000098LW-0GRA;
	Tue, 08 Dec 2026 13:52:03 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavZq-000000097QX-0zbE
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 13:49:58 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso43519115e9.3
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737792; x=1797342592; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=ll/0cplE0iPuQmmNpP9wB6mq+Vl6GLXRpHq8ERY4nuXxAebUNZgXL6HhhV6XPWFrPe
         eBcAaGkCqWizrkgqixlO6l1sRIQxrcbmSj4AxVE4nV3QRY9FrGpEJPn8cUkgKTAMkMgo
         nikOVzSefpHQl2v6tWCBTx1gAV7vH1lI6/bAxY2AZilA07qkLDvp1ssFUA1UzUkGvQU7
         W8oXAafGl22DSUggph79lPTIJqaOoQQFUcWwmr98eLEDfp51CNvPF6JjzFPTxoydF4IZ
         h0Y+laOU9qJ7myi1PYh9D3h/Jz0Oir2pLY3F0zNBMWERvFCCdEzbiQj4w08Z5P5+odo/
         P7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737792; x=1797342592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=SHLGQG3hGUICTUY3ROZqyhtItZ+fr350z8/uowlmIxOgfIH3AlHDimJCKdg3BHEM2A
         Ez+xhaaQxK6ACHtcxQIrpTtciaa5kRQ7XZ66ZyCy7+9GmeoRrxZHAHA0tRxKQ1gXR3QU
         6mfB8pLoz/7UdkQKvPW9/Ny2ENVuRQQDM2gbQ5g+QYmwjubyLIaR51ee77PZEX2CMIfG
         JqQMmJrGU0X0YfKQMDuZgDA58I64CmaSxPyXQzxNdi705kPIiyXhkORXl+K+BXXmsYck
         BatrBCFW33X056fmiP4b6oqJFl+mzUqqg/b4b1fV3JHxfjGwkATULkYMtH3pwzc+/X3Y
         +GwA==
X-Forwarded-Encrypted: i=1; AL+hErHkJqz9SGYPHf4QE7ufDlBU56ZPjFZzyE5+TzT0j4++4flc0erMMR/9h3ZJrXBoohCB+fm+aovUT6LtJqwYdQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9fsAToIpWluBWHjVhfGUW8bQbUgV8VqqTDj+dwj5LAYdVKB13/
	H319MPP9IfxMTb9vJFaKe0r8gLYW3HgPLtyAzRP68gW3spwDyp5PC4KT
X-Gm-Gg: AZFdTZf7YIteO1U6/74AW4DjF7iWa2BVasOv4K2wHk3FdVNjoyqUdsJmchbuhA2Xqa1
	Az5g2GU0KHRftDOq/koAT0WXcBGxTh7Q4SNDfiVy8MPAjQqWlQhKGeW7WLn3kog7IpNvbXnT/Pr
	TrAW3+L6FCL54hqEC7qN1vJKM1un3lFqdMa/j7pQ0sK5L6DBDxHhKDFRutXZhyuECqs5EIIO2yW
	SZOwDLH48/qFqlD8w/pxLNDwyxCmpayU7/JspQGINlmBB9Je4VtOIRv/g8/m1qqzp0Wdn6HONjX
	aedXJxMixLV4LgDReoXw6jzu+KV240JqdxwSGb4Ne7bEc0hElBa4J9azmi469/9FEs7TS8V3+Bh
	BWOJwQVLHyoMgZCkHpKl3VPlpHec+9nL9e2UPIZYycFRgjWh0bv7ct+TQvEB6GzQA30LE3EXT/s
	yWg9nElZl2Ek+KO487kSdoPwx95HiFavyYedozo871Sm7Sa1jbMscE8u7WbmHK55jDvqD2RbXg6
	ObzQzEX0GEewPGzore4/O/hRkIhDF+uGt7c5je3/PFGbEGh1Zcetv6mq3Xm/yU+ceSCst5Xg87i
	5fB2OPoy3NWiAobeNfAxXNL17iB6+maTU3TLL0HDIw7X5vJxhM1oTFhqoW2H9hmaEivYsWYWf67
	/wTyD7aGQPB2YDt9zRw==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr259866225e9.22.1796737792555;
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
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
Subject: [PATCH net-next v24 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Tue,  8 Dec 2026 14:49:05 +0100
Message-ID: <20261208134922.236684-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_054954_432362_F5F0A37E 
X-CRM114-Status: UNSURE (   9.27  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bfa5a7248973..a642823993c3 100644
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


