Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1C9606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3hJOhE84;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nX9L8YgK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=; b=3hJOhE84L0xh83
	5g0Iw0TXSRRqKFKCd1AGzble59g4DM2nGwW16bMbvJIPEhkTDItfL+5pLyaA96oxSMVCXF6TYSK+l
	CWLLZstwydjiEtUB/SDnprYK4dE+8O+JPRuUDA0hweyeSRMImX8i+oFr1bTqPxpxxgEUacARQyeCi
	yjwMhQFqT4/3Y6W18yIiusWQoPAwBKhp++BawTPu+qdBJLD4He4ErZdMkOCrYVZEj6pPO+3z2lo7c
	SZs9ZZSfosWkKfNPDU2/0QfqxKMoqVuQe/K3Ig5xJiCJzn1L6QJ56nOClciUEUkl0bqMS5Kh9QXEL
	+hCcb4gRfh0k3xFtycqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNKM-0000000D7ld-3q5R;
	Wed, 09 Dec 2026 19:27:46 +0000
Received: from mail-wr1-f48.google.com ([209.85.221.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJt-0000000D77v-1wHn
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 19:27:22 +0000
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso762501f8f.1
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=nX9L8YgKqMB/FE7r1qoBK5GmBZtPp4aZdIOiYXnY3c4sZV1iKxHJa5W15XVOuN+t9U
         oH3ycNuzl0h595tRmT0BWLahVRT+eO8wpYVWh1huigk0BA3UoSRMMtuMVgTxwpzjRDHd
         t+dSYxrVWxG/dmGLmUf9BrfrZq64WaG68afBfaNcBu5hwYX/V0ggX7iwIRc29wbHrcK5
         5KCrqCRHgMaBbXVkl+Xpn4QuPvh/rnOV5GSjZ5+c2X0bdjWgG9YR9q/Ciogs3FWN0G81
         YcMS46IaWKCXWWOdWgIbc7B52oB0NNDBx01B+3SSQSPmxU/7CX9CMpoLl6jj/ziSW27u
         yXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=zVue5gt2JAMeKvs8v/4Hai4dmIqgA/244Tf5cEHGY2PI8JCcKWzjWN/IlKQp2GpPNK
         vyaezlI1FdQddhlpgIVLgmNZ2BQB5Usf1UymXB3HAN8XFbk+rOLOSsT7rX3OCdOUfCiK
         +4TWgvgYk3nDdCv/nF+BQMseUjn078bGo5gcvWqv0d1CQd+8whbFTRoJSGexFLr8kByA
         sXWuwtPZBYXT/8xRS9ySACq49VAFQ59pJESQukm1Ju6J2eEFKBvTcJG6hzuanOCKHOIz
         +ahVXXpFzNM4OfcV/O8YzAx9P9EiQ556sYDMGToNHyB+zDqhap75CtQDobV5YRfQ8gE4
         RRAw==
X-Forwarded-Encrypted: i=1; AL+hErGxv5/DAXRanV7y6NUxmLkEOQkJJAnC68/hRQgp2Jbeo5dLPtGUj0Lc7uIsD0i4hjE+nQS13/Jox6bTrvmiwA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFpULpaTddABrI+hfoXOlGgF8PRKXdDJ1tiTay5N+1PBN1cVwYA
	N0y7A0+nB3f9lPVA7Oun9rietcEpEROp+gRB5djSispjojm1BtskkRT+
X-Gm-Gg: AZFdTZfBf7KjRM3W5sphtwdnVWC9EiGd+eSz/1ys2gOBm7fJll4OHTNTXo/tQZuXS5S
	NOT7PcARc7b4RNqcOkt2eXmYYdAJuHcY9aPjkoeut+7F01p0Gp889a6RV0V+XGN6zzkKL6RplRP
	xqVQuzzieS90ZjkKf/NS32+xgU35CiOokndjAUf5Nv4NYx5JitQAhWEZyb9yR9r27Igbfo5vLwi
	/oHCRdyjOVNCmtqchc2ApK9/pYg2Kt7EbU0QfF3UxjKW1e/jojg+Q4bkACGeF25hHo2aCZHQXIx
	rdoRjjc1IsrDKiM3PkVroqZtzpZjG2i0nWHaPkqg7LVz7T29uIBikaEv5z/0eecz93fQL2OL8jC
	G64q/NWWVRypSWBFgsopPGJnZ40b+YoZOEb80t5081S4Vz3YC7xb+CW6UlPyOLx7wqXow9nc+il
	fO6V2ZF4I6yN0rnxFzVboaTQc+fhm/ZBXFA0NcUVc7TMpzeO1BtsCL6VZnHEPj57kJHvRr0xY1z
	36hkRLOLSwvyLiWghzwN0emtk6dHcrjgz6iSCzJ5oPmMWPsigUu5tak8AWANEVbiiCQhnTK6Hoa
	x40wtMw5DJ5wRNfe9/Km12Otsse8IhT7tWIG5Zx5LBcpPXDESJz4z9ky74LoN62pAV5gWV2RvMG
	f0a5ThyHMb7213h3OSusuE3ARBXzyLyzJQQ==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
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
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112717_563743_46F289A3 
X-CRM114-Status: UNSURE (   9.13  )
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


