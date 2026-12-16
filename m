Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C687606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ASuTtC/7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5U32lp6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=; b=ASuTtC/7hXEglE
	0SDL9pKbc/CiDimI8Lhl+cBzTEv3y5hxivZSrrARhMT++uWnmGHH2Se0TG2gUsXFNZZC3SUQUqZ2p
	DYeNCpZPHDo3JBIWJ95a8VkgSlnK3s9WQPx2TUbGTzQtiwyZI8wsIHuK86Nkmrac6SErd0gTL8/he
	zZ0Way39101OZdr5XsorgZLC7OJF/Gi+9OQN1A557c27chks3j6R+Z3PWJojn6GIeuMR9R103qv0e
	psTPB5Stg1BvE7jmSti8XkLFEXRxPMw1r4dTgty2RYycGyXn6zcA9VUqm1L5XqXU+UDcM0YjwU2E4
	SbgZznNBqJJ6Gi1twGtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiyM-0000000Cldn-0gBq;
	Wed, 16 Dec 2026 06:58:46 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy9-0000000ClTa-2Yy6
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:58:35 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so13069795e9.1
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 22:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404312; x=1798009112; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=N5U32lp64EcSoLRD20V+RLCYVQus5zVvcQByMmBdGOUOTUE7EnRD6vIc8t0SGyqegm
         nwAD3xM4/HfnZTZwXQ3PpHBQpV6hNTIeGSgNxESHVY2xuKHL4MPrptNc+2ha5zU41cLJ
         n7Z5iZYPEoupaZ25DYOpIhAOPt/SI0FwxXsiZI9O7S4cMaM9kTg3YDi+iCVEQOy3QAXz
         RoajFJrQDKUopo7XOY1GAhVnxLpba7sMJVzcwli+p3TAaD16nzWxCtKe/MmR8acQx1kw
         1DRHd0g9G61kMH7VtBvtajrfxN61lObaOTj454eXguFAGubY7YIAlbJkA9Jl96cCwqu9
         ZO9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404312; x=1798009112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=D5C+HWI5EJ4thiYMa/Uu4bQpEWSxUASBl1Cx9DDGRfMYkDoiPMutcNOLLqQ/ZQ2Rfi
         XbN238gEIZf9HRDokJ1b2djd12/vo5Ygic1+ElbGOFF3ilUwFr04dfMvTibBkU6Qd+91
         kjlL5p3yyhRdNC1DCu+kkWx9Oc6zPvj8cR6dJ/3w5B9Fcyarqo9fKZGmZWSKuaFFBGlj
         P1HGmg6sGzy4oonBkZ/DARfVFdnt7SGl0e80MsrPnw+JSSWgOkfhYTJe3yzg9hFnLRFP
         3uHkO2A/mlqqy3FBhl829KrtQunGliVcS3sS0+QNTn2Q+alnBer9onzBMSCBWXzrIbwy
         dqNw==
X-Forwarded-Encrypted: i=1; AL+hErHWR0E39hZI7pyytg4dUn68f482EPz2IRnKm1Wbb3u1yH2BCceBzJr7bVTwugsKX3QO+rDXzxtpgP9rK3hnYQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEV/D3eZoWd+LOb7T+PjDwUnfjwikiESIb7HbhvOAFEqxmpRNri
	pnKx2sq5Ujh0VhkWfODCrNYejtcxoRNx+1zxlK4U9tqM95whnCLsztl5
X-Gm-Gg: AZFdTZeMpFfFIDkrBTBGbmCLU5vWMV32eoj55M0OXjkbYCg7+Ag8edkJ/LyKMGx70hB
	RrN/+6tX2zw26dLehltmg4irZy3SUj1NhxYwefxAeV6vqULZOV4VydNH5l5QcmcrXHlFAq+SvoD
	WR2QY2gvgKLFyAGjBxjGj3HtFEeoO7+KN4wTTt2NXiLBtskzP2x7H7B0MzLh4Pmby11RqxaREMk
	j2A7dgQkgN0na8DPfmmJ1ZquuWq2tX0A+Z2IaMNzQM7uPp8PFcaupOQviuQOMUzIbyZ8iubZnXV
	sosTgPmtzbKVgO3W+7gL2llP8fQuXNQuFL5dN6renT65eYG86n4FC0VTSINwZHdaxG/ig5HgsRp
	Vh8KBFKXpbwqX4VjBiMq3Zlnb+PePveEzrsiFKrBVJHVtd1BOYyL0k7kZPEV5FhcN4bqRiaKUv5
	fwyQzQd657lfTlyYymrujVt67djhp9v3bDWKNEpZ6DeJpw6ViQOVMPFMRoHeGuYVYHePA/Je5A+
	TUt6QLF3Xghdnvii7NCmmhNxPQO7+ulecfLrBJck3vCh2wZzERnrZIlifCNaGm21uNpFkW3VVNk
	lIa0Os9DK29+anr9DrL2IUyGmxOXpN5hTspj6m/94uMrQLDa+A6hMFDZ4ax0jgRie8Sbqb7z5er
	JlMgXMEDewyhCpPN04P4Nj7q2SX8+wUUjf1JUA5QVijvnLBCcgEjTk2I=
X-Received: by 2002:a05:600c:3b87:b0:4bd:9564:39bd with SMTP id 5b1f17b1804b1-4bd95643f03mr7696085e9.29.1797404311988;
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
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
Subject: [PATCH net-next v8 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Wed, 16 Dec 2026 07:58:09 +0100
Message-ID: <20261216065812.1788737-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225833_663367_62C25359 
X-CRM114-Status: GOOD (  10.71  )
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


