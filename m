Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD332606A6A0
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 18:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NTLWYEFT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RK+sN6Qm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w9BYgrihUs8b1L5k0r5FgMdeoLbHEQwdq4dxIBpKzlo=; b=NTLWYEFTdHROP5NCQ5lJ9zuNmI
	Rp0OYUAivLgcAhDpYGPulh19n7j5qVt1Nu8kFik3yeAUx42ActzyjRtgQqynW5vi9E2DIe64pB2jS
	cMjZq1469NqclbXrriN+uozM867FxuONbH06GsH7k+TVP1AGwwKNaU4VNsCdQld3P7GQShn5m7GcZ
	0cBMpV7L04eqm7MjsA7D11s0bGqeoHH9UgBgbzd3h2Dqm7CdAnDXI0LbBX6cnHImDyFzboHFUNfna
	CAWLab+y8aabappM+CVDLayYevzv/Z6FPPaIeZrtS+cbwyyZzToEcU+kMAEwPsUixJMUcaF37rwiA
	/9aKzDHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Lj-00000001gXk-1p8A;
	Fri, 11 Dec 2026 18:28:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Ld-00000001gVU-2Inq;
	Fri, 11 Dec 2026 18:28:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1AF3D464C7;
	Fri, 11 Dec 2026 18:28:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797013681;
	b=Dxflr0hCVdFJu96f4Egg1kG66iWOaCNQldFJGnJxoClXDmrL6Q5hQMftUVVxGGfOz52Q
	 2AQSmt+Ypv3m2smbItfYiAwzX9BY3pa0OOeStptIivvjm9OAIFJbc46VIGZSDdqTRhIsq
	 VUuXLZORrYUFxSekdot9KHQ+BVtazu2cDuVdiK8R87zfrgU9TMpNge6DGdEB2v3GYcUuU
	 CdcE3x16w0zn/RhSbRT014BSBnztEmf1wYlaHatOQGLyH2I/Tg0wwI4LAWkSRvuvZ3Pop
	 iE9CfbEU6vC34QR6U7kp2u+fiXNHebhz3ocR9K1U3S0bUhuNrgTYGmmDD0U086LqzNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797013681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w9BYgrihUs8b1L5k0r5FgMdeoLbHEQwdq4dxIBpKzlo=;
	b=QYsBqc9DM5z0Lh9UwAT7ny4poNc33DPKYH5Km1H8BEhKzzhDjGCzPQ1+C3xHqLK3SaV7
	 tcWX+DkapOvzuAqntaTSDTYMs23zlAG3n9H3D+2DqfzHEq1iD8ibdJ7vPVcrwGdOyrJiQ
	 Z10ojBpkzDmI7eyxozJl7RJ8pOpySmH48uvPJ6XwRTkKmsIiFy/ER0lvE6O3f6WFdp0mD
	 Pll/Qs9xrLJ6PEK1aFu7npvMYq7ZyDIVnIyhxwDCcXR0ZEx5dW6JSJGrq9pzW2edK+V2j
	 RtLZm8fhyxj3wqmRDfnDutxZLcF6nLb7JGoVYAwhs/NKBxUhEJTIDsCZcEodNzFUZxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 613091F01563;
	Fri, 11 Dec 2026 18:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013680;
	bh=w9BYgrihUs8b1L5k0r5FgMdeoLbHEQwdq4dxIBpKzlo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RK+sN6QmYw37F6DyVZXMr2/x17LnO6k0VYc+wPeLB0UjMCmpWYxVHEG6QN6T3fOVM
	 bn0QTPNVz063a2bEwZwEUYIF4tOPJkF6+/mOdUm1oYMNNzFNgAJK+t+6x37corHzfP
	 MB91A9PVAaH6zBYcPGUfGqXzCzemsJR/IF6MhKfOljLK2cqF7v6G3K5EHUAs2AMsk8
	 hE5MEnDogaDKyxYAj/APNZmPz1wKIkka5FcWYrnxgMgFkwgJZZnxU/ljWNWS8mvhr4
	 GjmRGbzVLqWtCBn8bftgk3pInzmzGhPpUK2fi+wIIyJGSGU4/dBCpfEeOj+RPpTe0r
	 8V/jqQmbYYkQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF8BE529A1;
	Fri, 11 Dec 2026 18:27:59 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 13:28:00 -0500
Subject: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: enable the PPE
 MIB cache
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com>
References: <20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com>
In-Reply-To: <20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797013679; l=2587;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=xUMWevq7lwxHi4T/6i3Bolylf3jKA3lFAp0w4hUGSEk=;
 b=IF3vUsUuWxi8G6/2iN+FmpACGXjXaS58Pcg2dT5MV+YzAWfvHfWQnyH5ak4apK/vVTPj9rc4n
 asOSQ1tEF7EBH6ZNPZttXbtn55S/nKp3+SrmosukR+6849kld9EJgXq
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: coderbri@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brien Oberstein <coderbri@gmail.com>

mtk_ppe_start() means to enable the MIB counter cache, but it passes
MTK_PPE_MIB_CFG_RD_CLR, bit 1 of MIB_CFG, as the value to set in
MIB_CACHE_CTL under the mask of bit 0, its enable bit. The update clears
the enable bit, and bit 1 does not stay set, so the cache has been off
on every SoC with flow accounting since accounting was added.

With the cache off, each packet the PPE forwards takes about 150 ns
longer. On MT7986, a UDP flow routed through the PPE and timed with the
receiving NIC's hardware timestamps took a median 34.262 us with the
cache off and 34.109 us with it on, and every percentile from p10 to p99
moved by 125 to 300 ns. The forwarding rate (tested up to 0.7 Mpps) did
not change, and a flow's packet count stayed exact with the cache on.

Set MTK_PPE_MIB_CACHE_CTL_EN, as intended. MediaTek's own SDK driver
sets bit 0 of this register on every SoC where it counts flows. That
does not include MT7629, where this driver counts flows and MediaTek's
does not, so on MT7629 this enables a cache the vendor driver has not
been seen to use. It is untested there.

The bug was found by an AI coding assistant (Claude) comparing this
driver with MediaTek's SDK driver. It was confirmed by reading the
register back with a loadable module: MIB_CACHE_CTL read 0 on both of
MT7986's PPEs. The latency above was measured by setting and clearing
bit 0 at run time from the same module. With this patch applied,
MIB_CACHE_CTL reads 0x3 on both PPEs (bit 1 is set by the hardware while
the cache runs).

Tested on MT7986 with OpenWrt's 6.12 kernel, where this patch has run
with other fixes to this driver; build-tested on net-next (arm64, W=1,
no new warnings). No kernel selftest covers this hardware. The patch and
this message were written with Claude.

Fixes: 3fbe4d8c0e53 ("net: ethernet: mtk_eth_soc: ppe: add support for flow accounting")
Signed-off-by: Brien Oberstein <coderbri@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 244522cb93d1..962d8ab2b216 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -1098,7 +1098,7 @@ void mtk_ppe_start(struct mtk_ppe *ppe)
 		ppe_m32(ppe, MTK_PPE_MIB_CFG, MTK_PPE_MIB_CFG_RD_CLR,
 			MTK_PPE_MIB_CFG_RD_CLR);
 		ppe_m32(ppe, MTK_PPE_MIB_CACHE_CTL, MTK_PPE_MIB_CACHE_CTL_EN,
-			MTK_PPE_MIB_CFG_RD_CLR);
+			MTK_PPE_MIB_CACHE_CTL_EN);
 	}
 }
 

-- 
2.53.0



