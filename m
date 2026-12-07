Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAED606A6B5
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKULuxuu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeqGhx/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=; b=ZKULuxuujEcYQ9
	vBEwyT90+WoyuurOTznRVUWHLkNDmnfpABnZk862EM+oKlQuIkIOfBM3zcXpOfFZliPDJqTb7WsJ6
	wVLQghFNzEuT63FuRLGIurO0xkOxwjRhtBHYoGuzL2tt26ot5aT6qwMQEDPtJreL3T+GVTWAW/3+a
	ZMXADQUI5Eg53iqvqIxKYlzv76AKVSMysP111ugneqJ4HQEHksddLUzR+7IVtqIfEs2IC5JqB2UTR
	On8mYWguaWp+4sjPQjNSZg+N8gEHguTdSbaz9tYBDTBHJuyoniG+rb4Q2gb7DbiCMHn1jw4NPbIoX
	oHwo7IbGJAihbyjYgarg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeQ-00000004L4j-0tie;
	Mon, 07 Dec 2026 01:36:22 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeK-00000004KwE-1Fho
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:36:17 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a32576da88so1624321f8f.3
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607375; x=1797212175; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=xeqGhx/PNGNPRjzwQHPRqhRPqMmF9LYPd7jvyBfPz8evQhqFk46pS+TW2n7k0ddnku
         VVSLjBUA5UkxmFZ4FXATf72i5uCe4i3JU8Od3JrbkSswCRUjHWZLfAtFcdyOYcAohiV9
         ChiD38sZayEcghAG1rMr8HL0PXxj5xlBZGn+/6rtDc079VW/4jahN1TQPC9ENYVDz+K3
         xpkQobG4u3x5HTcdjjqYoXJiNHQCORw1Y6PJNt4fI+t1iBcFylCndvMJ9Y3fkbw39dz9
         0WDafoOKhjsR0bBLt4IVGd/r4xO44KScB2+aX6v7OR/bEZeNRuCxSHHSyefIau5PXZvK
         aDsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607375; x=1797212175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=2bbU3hR+eS7y5MDTHCc9IuLm86LDzJsHPNul2DRBOTQYA99GVVi1C7HPsX5pkym1LH
         KHctt9uLVTfa40C9b/k3FDD2HgLVnWvEMm6zgLRn2j+NeFMcO2wn/cQXOgG6It3LzWSQ
         PoaNuC26cDefKKqM07xrKpnusQmL22kaDQguTgnPjZJ2iNS0JbFRQSFzSEebNCr3rd+h
         m4LZcHsHw31XEYIiqgNOqokkXs9CthqVzotwsQI6NsTWXoyI3951U28H5ndDYWaCmQj9
         ETeFwPQTE3qdkbkITirmhBtqfuVKIEQ2G/0O3Um+jVsD1Ogs9BpnpjNBEGn5DWSuQMEo
         2A8A==
X-Forwarded-Encrypted: i=1; AL+hErFS+N1hzKfB5AN//8Uxj57+59+Auc9ilIql+uBTX59O43MsfATmh6tVyLnGu4rwMbsiRLDDLfCXNHmyq4ISag==@lists.infradead.org
X-Gm-Message-State: AB4q+uGcbGeSL6Ai4stTIRt+H8t/X5ro4i7AFl4gi3GepStuaXIii9xU
	IZAXXj/5ICrNY8jjlrDXnZb+KoaUdOSuzR25PYnz2izB4IazcqyXmDuR
X-Gm-Gg: AZFdTZdV2mTA92tM8EH28aEUqFQoPKmfZt4sd593n16PZim79YJEBL2InTdIDbw1A3u
	FbHsLKJnrEZLuIKBmo05Cp65/MQ/bCl2RzQqhbW0EI9T+bj0dPbVbJzBgN7TszeJO0+tYDOoRuO
	AcH4K8yt4ZwzJZjaJzc6M715xyKRZDle4Rws4JGtkOlRZbEIq7z5X9lNCSz+Ywb9QXqO6nqHXb0
	yPpuQx0q4ra68f8XgFOEoYMARzEhUP4NFNpMUVWFKiPMLcLdHTDwXOD5M1nGGa8LNiSqMTmEwsW
	1enrdXw+26aMamfjKiSf+QVJGf5DHYrI9iF9swM3nz48ZT3uL/oCjzIuu6/zkxGO1pI1Q0zRZho
	WfwBQypMW3RcocGUeAJIJx3lGY0dpjpETdzE9q1l6OGwnjfNUsN5yEDvGfCCKlBYDnZeU4D1hS5
	0nxyd/7LgC1LV2/GPHzSsawzEAVmKzAzb/mu/vxHzxPnAxyahKT3bl7zvE8eqnBnraMpKG3eUfs
	rs37WsUfBH86FGRtPSlYXPIgna4ki/kIdZLKmgPOBY0R8SvfXQ1756tDW4abB10JaxPBeOKoQDD
	4n8GDe+xQLbCjGtF5AHa8ZJe3xQ0uoR0QUd2QTkpfP9kO+MN1grcMWAuoFfcQP9xfU7o5Ud3x6G
	zxH1BTD0BdqU+rIQWsg==
X-Received: by 2002:a05:6000:4b1e:b0:4bb:ac0e:51df with SMTP id ffacd0b85a97d-4d1e9c1551emr16173295f8f.43.1796607374603;
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Mon,  7 Dec 2026 02:35:33 +0100
Message-ID: <20261207013537.329845-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173616_361063_7F1F039C 
X-CRM114-Status: GOOD (  10.05  )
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

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0


