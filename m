Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D528606C2AB
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fUXsD/2z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=hVDoG4K4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khb2LZew
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=; b=fUXsD/2zFb4hMQ
	gLX/mK//qfa/W7SPa/yX52E7n7vXU6JleJzbJihu8XOpmZL6HjEEhxtYShZQOvoGppoikFU6/r0/K
	48jOs3vmQjUIWXxZMnzQO6vnVPgCWd8MeHhqlaVXPpGhiMue8b0Mhk5Lnjo/ydKfMd878zXyU4q3Z
	wRBJdsr9dOYc2TLWy4faPib8BO4kKvVczTyckK8kokyowEqLE5YRb+m7EAbgZQt6S8ebiT4QycWGm
	qHdBCVsadld3p4RygL0bQzSlxvxw8L+oNhYDIVRnyX9P/GueSZf/Wp3JzSG3qCknGAcOxf4aDbY6d
	3sckUW+mz2NlRr06ZQFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeld-0000000FOMW-2dMx;
	Thu, 10 Dec 2026 14:05:05 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelb-0000000FOIc-31ET
	for linux-mediatek@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:05:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=; b=hVDoG4K4koxUhyjiVN7VM1aF3/
	VmG334Ygc11uFDARFo/Yo8L3rn02wM8e7Ve2ovnOZXu7hCYBHaAMUOFqniQgqZCT3XQNLW06Np09w
	EBvbFEIHcOHhooiin1GTDXWvOQUmfDN76Ca/HXqoBauNiBlvoa8PKzlSpblzh6tCNdtDQ6lV1/wxT
	8I598romXbkZA0bt2QjrFimn2jRdkKrCS8sskQGEgrUQhxko5G9mczig/LsrZIXgqtyakmqRe7CG/
	Qsj4AMnrkGF2Qw25ruVoy/w1nn/6uBhmykoJnVm6igoSDSuX+t09NzfoUtzUp0FyaSGTvCFmrPzqS
	pN3HSRew==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbelZ-00000005jhM-0cz1
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:02 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1464135f8f.2
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 06:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911499; x=1797516299; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=khb2LZew23EF+dQiOVXFjm1E7oUTxgOkeboece6OxughXZUkQnfPLCCQgCrfCjVLI9
         LwVEdrN54SeGLlb51Tk46VpKbQzx/pO8BoPFOST19dL4ERHwKC5Sf8xRy0ACpKPVavex
         Y6KU5wmhphykB8bVXlYywzR91DVXMn0mqlp+zpOBhgd/MvRMCIsGgSoDMoaQQIJsPivh
         DA/Xvsrhm/GUgnPlLB+tdLEaAUWio9shMBW5OQatZgglJroVZCvIjH08YBT8qeWsBC9p
         TBOO0k4/OBAKiij1Iu7h1JTw9UPcELrj6JMp3npXzkIDiIpkwizHVe+0IxuIT3aoMfOp
         WIfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911499; x=1797516299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f26Cnnn0XTLNRcZbN42DS8bbVKklc7go2OdBlNIqI+4=;
        b=zx34u7FxErpVJTcMyilgasO3q7C1ovK51ldpam9Vput9krLAb+QBz87EhjvAOoSP0J
         UM+Tr4Ez3bPR64PXRZjUzD2UXW6MxGZzGNnmmj26AuakVgduig+AYIkdjYaZ74IEJWZ6
         THGJkdHZV08E46KL96xqjThp1emlhKzpvE7Mfu+Sw2wtKkq0Aglw6EWP/5QX6KoyKibC
         4b1SUq0JLM3mqBlVt0+iM0Cvax/maO03LnDLIl6B36J5Ft49w4USpfFm0n3fj9ZiRvvk
         aTS7uGX9vp/dtxTZlM81lXlrFKNw57q7COmrzARfM4NkXbDJcPOBJfaKARECsAvUN2dm
         07Kg==
X-Forwarded-Encrypted: i=1; AL+hErHnDHNyQqPU73kFwADOa+frWE5dGJRg1/g4LibzVVZiwGiWjI36tLW2NI9llO1Cy5X0XokZpisJlPTFQ/nplA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9VBInt1I8O3hGpn5uiyxoXJTK3QKV6t0Pb5EeQAsVQOwFY40iB
	xf0PeGOIdrsrznkgfIQie6PmLHUYW5WIGs5OHzUuEs7ZP9GgTUlIWo81rBpSt6r1
X-Gm-Gg: AZFdTZegfyHOMddBEm7TrQWnyLUysdjVqcp87R27oc/XMYW2JPn5HDqSAWA2DI9T4Zk
	obzAdMyv7nzs70cpou5WrLRCVgG4uqR3uB1Dny80aR5+pNjdjNLRYBxU9qDZCHjINPtbzQYPtYF
	/RNnqL7DiUKlabKJtlCZtGkCUBnEyPmO0Z3HC560+P91VwgLMNiV0qzPZxNVWCAZkdWItu8nLZ8
	3HHE06b1xZ3WKxgxZgrEzi34pPOJ1NJwFOCa4wxRtm0deQnInBct794uX2EKPKTbnlB/6UeVFfy
	99ChdyyXHP11PSribkDHFB6oADaNRlMP5OKLunoX1sKvQZLMLDKtCAUVed3L/65dXn5Eu1XGDjm
	WEu+rZ5Y+zZ+AWiNrYDZjJSBU3sDRNpVXPUGqH8EnxpbSmdNq4mckuk9rOGdmJy0NlFFiViWPn5
	JuztVE4H4NaUeO89GQrmGXUrNF3WezgnfQdjyahaj/NDpCk2F6Xz9sdRSL2edSrtZ5clpnvwm3A
	mfCvILisksRV3qz24O8tG0cV1kmi0Je8sK9y5cKQ2QIDPQb4jCp6lJYXWP3CnjsPX2j/Bu+mS/a
	zpjkJTePuqRiX94HKzKCrxNMbt6TRDSCF3tMChxfoO4aGRRu/juJYIPcWuU5Ta5mTDfhowKV+9L
	1YOetLplRB/QINsDk3gZRPMshoK6d9D81Xw==
X-Received: by 2002:a05:600c:3484:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bc0ed66388mr105375255e9.34.1796911499525;
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:59 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:28 +0100
Subject: [PATCH net-next v26 11/15] MAINTAINERS: add myself as PCS
 subsystem maintainer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-11-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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
 h=from:subject:message-id; bh=Lai1Opcjizn0t8tg0I2ZYtSD3gBQdfePE6nt09KJo40=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxI4U1qu2X9TR5zzweDXq8wyovai2AlxIOl
 9vRP0/hXliJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 1+xtB/4/ufnPk0y76D1Pwo4pZMVbwFwbbtm5X6dyriRgRYCknFq+U8hvPKIVt3xg+YdONAuLt22
 KbTQ8baO3ccN1XFccO5zs1dDFE/r8mFTQzgeW6CB2NToZhxTQGYH0iiPuduFEz+ah8Z/9cP64xs
 VPXckqwHIZrFUcQdRP3F7MEI5A2RDIUEjkkSrV+NXYZSE/ED7KHXlHdQey607Jqv7898wGt/xuh
 3hAhwlkErbM62RfUvvW68qKnrsy09GiOrC4ecuGR2G1b7oW3wApqh0ttEpBwNh//3lfANK4XJDZ
 4LaDayKqpDt5XcXbRv0kQzPMpAeJtXIeypfiAwsGSmxzqdh/
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_140501_210132_C572E949 
X-CRM114-Status: UNSURE (   8.23  )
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
index 70be821a1bb3..ee75f6acc2a8 100644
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


