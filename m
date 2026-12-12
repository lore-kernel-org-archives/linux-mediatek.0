Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EF6606A327
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 05:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZX+3gmgG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nzrv5SJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h//AwTecSFaOWq1mxqwNqtzjbCleiAXR/kJkzf1uCyY=; b=ZX+3gmgG56Do+fwPk0wOpFXxGy
	ZfjOqL3XocWuF39sjyybo74lM+TnOHYV3VGRw71VMiJEobfJuGdMNM00/G0Mk1OjtYjx+cuEkeHQ/
	m6oVEdnCRpgVEkgmiwds1EwKutFyQ35kETcJPvx8yTfjdikI3cn5EiroByzeCajyJLtkczp+zma4B
	vNl36fhwdE6sKdXI7KToaNVJ88U1eYocXEzCdNq7WzZXkIq+exWiYvOFiW68Te8cW1raKg6mIAR7T
	Tv2J9Plfu7HdEjvfFpnVhQOI8XiEdfXIw6lt7MLBZjsdfv7GZd2kuwb2ErAb2/IegCWiU8UYUHFEP
	oJMLl1jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcFZA-00000002X6m-3qmv;
	Sat, 12 Dec 2026 05:22:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcFZ3-00000002X4k-1FNI;
	Sat, 12 Dec 2026 05:22:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3E5C4083A;
	Sat, 12 Dec 2026 05:22:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797052952;
	b=DL89vTLyFOK32nx+OoyvtI0kjVa3aJXW9j35sk5BMFbmWiACjl9Ibv+RL2EZwqJkuNN/
	 MzKbVNlCtlPgyACmjJTrzaU6hvnV5gu9Y3hV7MOV4f4KLQPNttIIB2u4aPVAwwKZgWJ+J
	 vgq8mhdM3iBjI1XDshs8j8HYxOYGBKa2/CO7wk9msZ68xBOlLW5wBRO2/O4TlocEG4m4r
	 3saiGi/grjzLGB4BD+dJORYvnrACNLypLy/cfpZJYySMkUDIqpYcrNH9yJ3sTAvraRr7M
	 eOxW0mIwvCPnAh4emsIYA8agdUbcT/qf0TPS2qrCw/2tonyMszo0BcRs7nlMEvEKDhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797052952;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h//AwTecSFaOWq1mxqwNqtzjbCleiAXR/kJkzf1uCyY=;
	b=eDMylIo/mBnF6Kk1Z0N9ocfksplNZJs2TzXgMgHO8mysbCD8lVEfFXm1L1sRXjdKX5Yg
	 4aAcKZ86z5B5697D/5PlP6EQ+sb6XCipsZ1JyhrdoWMsQ5e+N+uBB27Ew8vew4Ca2lQty
	 ZU5CxtShfboExQAw/2EmigApwQt66l7yrDrqzw54a6EbEGefTGjURe0Yc4Nzsg60BCP+j
	 epdwKG46yh25+VEq2UlXPu04iquMfIp8QAP3glDvSepn/J08yhL+xhosdp4EWefPxHOWG
	 93MbPEGnMhgdcCfcK+TojVxh29mqa22g2yzmwcwgjov9ptSJdYrhZqg8RDDymdMWPwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 184821F01562;
	Sat, 12 Dec 2026 05:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052952;
	bh=h//AwTecSFaOWq1mxqwNqtzjbCleiAXR/kJkzf1uCyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nzrv5SJL7dGfQAZbzm8tIRroW3jzsRPY4HsINla5+357qGDggv1Oc2gp+ttitYTR6
	 dXt6D/E1K+wSaB5fLxeCwNp0Q13fNgvNG6f/gYxuCafpn9v9+TYS7xnBF7hpEtkhx7
	 YHXr6Iapm59I8zbzlyBCGjjGi/pNUmJmF8IhbXuHzHnyr9Hd+wqtxyIdI/t/4MFrkl
	 LIhSd/iam5EXn9BZ704TUUrU/3nSsyR8luvhv1bIvlEtoa4/2CZnLHosy9quaKAeVY
	 laahFB3d98n/QK/Kb8nwElNiw35A5irL8rnhj38PNkYxeRjMgfOmoS6uEwRuBsFTyU
	 2TOu6RlRKxsvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 93CB252C70;
	Sat, 12 Dec 2026 05:22:31 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 13:22:28 +0800
Subject: [PATCH wireless-next v2 1/2] wifi: mt7601u: write
 MT_BEACON_TIME_CFG on TSF enable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-mt7601u-ap-mode-v2-1-32e4d22f832b@proton.me>
References: <20261212-mt7601u-ap-mode-v2-0-32e4d22f832b@proton.me>
In-Reply-To: <20261212-mt7601u-ap-mode-v2-0-32e4d22f832b@proton.me>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, 
 Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797052949; l=1287;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=bg02VXDFABtu3VrlCqOSLTqYRBHXExiM+L5EkCn8/m0=;
 b=Np1876hAhjDLJqG7vGyLzRr/rPt1CbmYfpOeAA0tHxQsp98h6ZCA9z4dgPQUESEvF0NLtEo03
 ij+3bux1ej+B3FTIZrYcYWXOuS/q+BAu6waSBtyOqhcyAQNwsDylaa0
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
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
Reply-To: veltoscore@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Veltos-Core <veltoscore@proton.me>

When enabling the TSF timer in mt7601u_mac_config_tsf(), the updated
MT_BEACON_TIME_CFG value is computed in a local variable and never
written back to hardware.

Write the configured value to MT_BEACON_TIME_CFG and select STA
infrastructure sync mode (SYNC_MODE = 1) rather than free-running
AP mode (SYNC_MODE = 3) for the existing STA path.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
 drivers/net/wireless/mediatek/mt7601u/mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/mac.c b/drivers/net/wireless/mediatek/mt7601u/mac.c
index ca9cf628e..e88980024 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mac.c
+++ b/drivers/net/wireless/mediatek/mt7601u/mac.c
@@ -280,8 +280,10 @@ void mt7601u_mac_config_tsf(struct mt7601u_dev *dev, bool enable, int interval)
 	val &= ~MT_BEACON_TIME_CFG_INTVAL;
 	val |= FIELD_PREP(MT_BEACON_TIME_CFG_INTVAL, interval << 4) |
 		MT_BEACON_TIME_CFG_TIMER_EN |
-		MT_BEACON_TIME_CFG_SYNC_MODE |
+		FIELD_PREP(MT_BEACON_TIME_CFG_SYNC_MODE, 1) |
 		MT_BEACON_TIME_CFG_TBTT_EN;
+
+	mt7601u_wr(dev, MT_BEACON_TIME_CFG, val);
 }
 
 static void mt7601u_check_mac_err(struct mt7601u_dev *dev)

-- 
2.56.1



