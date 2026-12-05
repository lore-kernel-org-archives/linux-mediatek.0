Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5C4606A339
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WGVoXEF+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJubd9JG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=; b=WGVoXEF+zqCQQU
	hPXWAxqaRPZfsrbdM6zlg0jMLejoYuYyDnfkKyp+StCGUojqYlqFNamq8LIrNFW97L92/00DkAUpJ
	ZY0WwIOIQu75dqg8Dbu5aaRqcwy/uC8FOjfzGrjlvVVjC2Xvud+vs+ZxMz5nRwGtYzBvMV6oGVEnz
	vJKXl49yqh2THP3y/qk0iWzsyIbV9kTXyA3gE1+O5XK8xiYlCGwXAU1QKmpURMOJJJbkyncQCGgBx
	uC65g/WOp4lDAwQEpdcPx7CLGWFaKvWhYquk1LmDOo61ngLV21LuUnqGHtAaVfcgUwNWFQ1C9C7St
	VBAMkRJJGAGB0lC/LBTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTa-00000002hM4-3G6N;
	Sat, 05 Dec 2026 17:23:10 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTV-00000002hFS-192N
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:08 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f0481b35c9so14201655ad.0
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491384; x=1797096184; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=YJubd9JGhvR87AeR2oS7/JFqDchcF+qAHKMjge9VLF+I2lMmj1MS9LsH1YoP0nLhvh
         6OB0Dei1j0BRrWgZgoi5XSVa6xlIuIxTw3I/bertWxTspwQTXNGHx3L/7U4TnOLzHYEI
         aJKpKl+NUJO44F5AQX3mFvS849TnsZZ973zfCk+km4sZL/UuCIin1mAW1tmjcRQFFOoL
         wGJnx+AK6sQ4U+8SclQRnP8gOHBglrIOXGSbRFhfGRx5Qo1/wX2bumXU+se1S/WtBTAU
         hLdEWVaH3h9O5jLznTueEJRxPRknbppJVszHmQgfDGW27VWBPe5guxx9yh8yE7hahJwr
         flcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491384; x=1797096184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=wO3LcoiNworNgGHD+2UKmF4YznEOeTMfYx9f+U4LE/8u8HZwEl0Z2ueOwc5PsHbVeQ
         8N4CXfekWC7SqWn0ZAmmINfEUyUXmy8BRTMDnkrTQ9+U5iiPMmt/DhWUh3N88hUaLuTC
         F71fadhCN30vQxBw/0Wrw80MNR0l+PNXM9kTQRTVpIsrY2KluVwGEfx9ww5sgbBGY2HK
         6YHa/zAlx3S7AGCb5LN7ZVSA8XuzdKwmiBe2QSPtIbC+OrEIxw/t6T7y3qEewk4qM3We
         96yLo4flAOVj5rwkkzwU+GRQuC9b4jXo8z3U60Elt9ftikNSxzqWcAWh32BFP7Uwe6fw
         INUA==
X-Forwarded-Encrypted: i=1; AL+hErEd8TTaj6af4NCkebyi+0xjbM9MoqBr+CFYjh/GE6QdoFmVAnoj+VSwHwxSL8fTyf75cNqmDDbJgQUO+bpP4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQi1WK9y4sbQ6kD86rYHgXG8D82rf2YiGAKg8JI/95alDeUHU2
	Wl/JCTWxeqy7YVIvojFfMlAXOQsKAZnFi4xvvf8m3kYDTKXuV6NUrMsd
X-Gm-Gg: AZFdTZfJnhPcSc6ZbORtM3LugGCprfikBN8m7iE0QGjy+5L3wH5/A+RaKLpElXJJIFG
	/2yGKMS6AZbeAM/mG4xXqo1SenA9DtrBMFuF43z5oaejwHsz2Cx80t0wE3pKsFPxfaiKQhha3eM
	sF4m9yHb/vyfh+e/oF1jrCE4wtJr1GQ7aTQmz2oAzl/vKRV3n6kAhR6QVhQiONMvuAyeYUmZcWC
	4CoCEQfokW1j+D0KELMfpgg35sSPSOu3QuXi59lZ67rRWIpcQUTvdBs8dhC5BcwFiJ5Ogm2bOQO
	b1bJbcsmCh7nlrOABkM2GrYFVH/2f4ENMwxWINeY8uRZWb9al80rilRh41cqVXJWwIVJX6Gg9ZW
	G1/IuBb5OujjC7c3RcfqvYsdV5T2HcXnsSYBbmtxqmzwxaERWSNYX3Js37dSnCc9mLJfwytlGDA
	iuGijU56sSC87GslEB3hkSvQCjJz3ViWiM3RRts8IgrBrvzcAhuv9Q/6aKWEE53QIpAl6JUJo4A
	A2zZnZprjKkV0fG/lc8VgNWo5Yk3r3eP4Yw/FLGUQsy4b4xYXJbLYB/6/QCmSZhma4RYQ6Cvk/3
	z9dbktreLgtWOQ+u68cfdzmD/WxVjcnVU3f+sZxF1qBQHct8YhDHqUuTsJgbIY83MOa61LQZW5y
	d2x97WoT8Yy8NOsDWxXNCc9nhdbUXhWLlkJy4FIqjrQYw
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr3296345a91.44.1796491384317;
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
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
Subject: [PATCH net-next 09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
Date: Sun,  6 Dec 2026 01:21:48 +0800
Message-ID: <20261205172152.3142989-10-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092305_324089_2E299D12 
X-CRM114-Status: UNSURE (   9.93  )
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

The driver supports the RT5350 frame engine through ralink,rt5350-eth,
but NET_VENDOR_MEDIATEK can't be enabled for RT5350, which is under
SOC_RT305X, so the support is only reachable on MT7628.

Allow SOC_RT305X.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 0f9fd3659b..15a6468c57 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
-- 
2.53.0


