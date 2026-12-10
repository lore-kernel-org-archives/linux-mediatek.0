Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E084606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 12:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x2oRbRGO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw7aE1cQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=; b=x2oRbRGOL437B2
	oANzZNLugI95o20aUXprkV73P+T5XrQcs/pEc9GoIvMMVe4+CBnUyXceNjEkWfk8ZI7x12z47OteY
	dUdTPEHX4XDBnoHffL4ip1MYmHzgZulmlQPWEBSz13T/sm1kIV4AzYe/joBenkhAItmcfV37u6HtL
	AF203UQn339252x6HuTk9y2IfpSIbpky+lJIrV009V5nmAbP1oos6FSSoSB9qXjA9b4ZjvnOx1NHl
	LLs6Prh4OGq0w66n8BRKxUMA8dOmn3Nhfplwxv3T1lMaUXIkwm9cJEqOLoxCGa5DxrHguF+W0i/uJ
	4CUoeKFtZ+zOxnXREvqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdNI-0000000F1fr-42I4;
	Thu, 10 Dec 2026 12:35:52 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdMi-0000000F0my-3ujN
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 12:35:22 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1718093f8f.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=Vw7aE1cQnmQez5fiSrX5RfhmrO2XV/DCQAQx5udG+sGXaUv5gebT951RFRCn69fYDu
         t/WMbXgROQ2eXMf8CvmItY6ie0Z/QmERTd1ROALsKqYP7xXLCXhsS4VxHRY9K4+UGOFo
         QDNtQW95iQwWspLEokmNb6/1AJlzu5WeRrgelIUbIOk5dTIMT0Fv2IRIF9d1XKlee7iZ
         54DSFdZmgsXZ6tKH7F/bcaa74j4gbUIcTe73Xw5NqmKnT0bE+35iGbIeV0AnfnwRM6lE
         Wjbeuc4LLcyvBn7VRujYnVDB57soVqgXHAS7xqWlObSCKsKF+zGROhpFVXKNxNmhoETp
         u9yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=gZ2UGFCWxaobvc8/nwtXOSr/aPhpTfQwkf/36ke3EfP4sJzVll3+jqfprvOBNwYHsG
         TB/fN6Rb9ulEqA7pHnn/bfrcVmHYskIRX0F+LuI44gW2/xlSN0EjAMwAH8R3eW+7tLpz
         hmD9RAimFbMyTVad1PemK554OZ8Lp2eBQVEjrSigbDiiX+U1a+NnXIrsd3EYvV6i2jhe
         7GLWRXXk5pIrf6RV/tqzAX7NMXgQe+HyASyM/gdbarTV11pysQ6Q0aO7ZAhgG1efeGYr
         hh5RhhScIEHSaG3db1qBpXNqb2Ft3CPSBthJBd0fLm0lXr7Q4iSJgffsxbqOaXJzWnYF
         rNrw==
X-Forwarded-Encrypted: i=1; AL+hErE5PRCS2XPN2AUfRoO5p8eP0e+V0AQISBocJShkFsFKvL00y9WrXXIBi9e+jDqSKBDbC5qJTLq/QZa2Newmnw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFOW8Ndcyeg/1IaN3Mqjimy1/PN3nUNO/NqxOPxCMewrKri9chb
	FTf9f8B4hayZ7rA1DBMIvMYWf53xhPx4z9VF+O5kgrlna/Hn42A23Url
X-Gm-Gg: AZFdTZcyxSIYAqcPpP8cBOWuXVs8d888LnuXvqugCzM7yWo1d4SwvKFBte2qO4/TSF+
	T/YYDAC2GI9uEiejhyIOidnXdIEQPWvjsY7VCS/Iuyatw2R/Y2vZBSEEsbrDc9MGZSzOisFIKMR
	apelRSWJ2gfiVir1CmNJ57/KDnNwtQGLhTEl+j4Ro2MouwFdar0aM7uDc0VuNvBd5valz9NVa11
	NAuSDgY+Bs4RTSRgkxuoC9gxe5K+gIzfa/zxLwwC+lNNNSgOHqOxpwB7iCQ0KORYW8/dhOzsfxD
	cIj/bsQt8ZUTkqMq6scu9HX7RUYApUhxaxBIDaGkXchsG+rOQbtbYsW/UnIWPo/YwIghovFLRAi
	uE7flaBnjpYPgk6hWBl3y79jTQMYqmZYXjq95RhAsIPxcmHRYgbZ2WkxqdXAasAXZOshVfgJkwn
	ncUbOSfAXSjuFdGBC29kTAwtwQKWelEX+SslvcpFt9DqO/bSiiswixGb2R9+tvtePoay9q8Lewj
	2uF0TmyZ/oOfvpl8oUcpkk7FHWxLwgYs6c010gSAscpfZ103KhLheWu1tn//umUL0TYAciVqRT8
	za2KS6EXBK63T5sc74eWeeebUkbFA0a/TQw1vbmkLx/7UWlmW9Q/7wMTqvqNZJSWVqK2I4lHiFP
	2wzaBn8Irb17f+qZ3nl3L3eCpjb6rzJ1IWw==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043516_996753_B4BFFFB1 
X-CRM114-Status: UNSURE (   9.10  )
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


