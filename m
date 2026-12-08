Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C41606A338
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 15:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aTSsqiRT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYyZrxYR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vv1X2jpgaRxuf8hsZeLNNLdtpg2cimVpZFyEKq06dyY=; b=aTSsqiRTJ0kZyDAp4hLe03FIL2
	F8ZYHSwV3gzhMCCDNaQnmTG/Mlo5rgwkLlUoxa/OH09M8oloU/pYG44O0VyQZQtTH3t6naQYFxSFk
	74GXnjf6ybs23LWT1dKp/XXh7IxEklh6/F5oIXWysgXQOmOfe1fRnEzwkkl5vR207KKW3jXw2Ec3o
	Z4r5COo64JPN34xRAvSmRIMT3p7a/BbqIVuSQYrQa7hNyfGWFDHlYW+89aFAD1TjHJlLUgpBnHhTS
	oxvRmhJt0Kpm1oJ141lMU3L29faPmb3EhWGEyMuRM9+NoUVDvCVu9lrJJABb4y/DTGCU6HMBp60HC
	TBp32A5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax9m-00000009Pgb-3FhC;
	Tue, 08 Dec 2026 15:31:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax9j-00000009Pfc-1SAm;
	Tue, 08 Dec 2026 15:31:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 692E46210C;
	Tue,  8 Dec 2026 15:31:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796743862;
	b=I1ygnJh5tDkOY/tfhzAxbi0aTrAJ0ROpIT+81fDUIHv74hJk4OlhLjMnaa0URHclf7bU
	 wxU/ypIwLo9t024DIpj3RDdxyG7YzcOZkorZHB1S4QjFwCaDhSRl7tUUpPmBmiatBbVn3
	 e8Pt9FKBsrmOBGOVZ1ORLnToVlljvQ6aqBZ1tihJosvhuVSt7BTyW0jRWiwmiQlEe1u4W
	 pu23Q2MpdQciM9reTe8xjm78KfE8j86aUMMCJksQVA886sTb1Sc/30ExGtJxOmm3BQLuT
	 5d3CTpwVZ4O7KNiJvVPuh9CzbDK0Ye03u5Lq1bd2hutMH+fDMVwrUTwt086jfFQoZfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743862;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vv1X2jpgaRxuf8hsZeLNNLdtpg2cimVpZFyEKq06dyY=;
	b=lu0ddhZUY0pgyoX3pqYz8VBqTTxz4TylURzihZm9LuEBC6rKIHnhbQQk42ukQLZvqAVr
	 YrTcnubrhekterHe/Xa0G6Dex8NOeAuW1cRynG9zwLamWBy9UQecPrPHPyXnFVmwQYzUs
	 Dx77BXME/D3IiXyq8zxSpV7em+8ECvlMy8SapwkRykwpfNgnvE6BRSCdb78ESAW0xdyIl
	 UXPmf0uzm+R5imVZsZPq8iTcMGM167BaqkrXheVFfsi6zAYbEwcx8Q7Iv94yWHfXW3Bc8
	 /ZFfS8yyweqr0+5xVM7+ttfmYiFKPn6mgvCbX5G+AKlcf9FMy8Y0lChTawLGaHTOrjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3A171F0092B;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743862;
	bh=vv1X2jpgaRxuf8hsZeLNNLdtpg2cimVpZFyEKq06dyY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XYyZrxYRP9b79XdzhBXy//YlubeA0J+vaEKNI6UcFFUKAJ+ka0hHLc5wPV71io4VR
	 GmEon1m73w/s9yV60L4Z3ABwSct2RVJKwQE1DDGDQ7X+ecWmzsdvgNSqjNiDtD+09H
	 JkWP47j7nB4I5c6fvXjTGgFjoFI9sNqulXIbGykko6lKpIinvHb5qNDiLoFMBkKLrm
	 yptGBVlsIwmQErGxws0fNmYuxbm/sa3Ydeng4DDXaidFNtS38dpS5sVZ+aOabYeWQH
	 2x2BdcJhbMco2rsHT8mZ7wWTn/BqCl9WH6ANhEtCrw0X9IqAA6ovtRAiji75Xg24zE
	 jxG0k+jSvIsMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1ADF6513A4;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA
 bookkeeping
Date: Tue, 08 Dec 2026 15:30:33 +0000
Message-Id: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2MwQ7CIBBEf6XZsxuBxmL9FeNhoavFpNgAmiZN/
 12g0ePMvHkrRA6OI1yaFQJ/XHQvn4M8NGBH8g9GN+QMSqhOKnHGKelOCZyHidBzwv+gJUnqzan
 tjYZ8nwPf3VLVV8gk3PYyvs2TbSrSghmKjCaQt2Opdv2x6uv088O2fQHRnzGArQAAAA==
X-Change-ID: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796743860; l=1333;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=UhbLsEaQUHVQmWrYMiilQG6j9zMkbW0M91md2AIbTwk=;
 b=dL1ZZBX0Gfc3jPMJT3QaJ8VZZoyedCSbYLjX+ZCHLkbGS0XE4FFxwInWG3dE3oSkfIJFXn28I
 Nur+dgOGpQXBL8BYTZUnBfhqqdSDig5XkASQLnGlEz0x2y0dsdQT5kP
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PDMA packs two buffers in one TX descriptor. Keep the skb until its
last descriptor completes, match each DMA mapping with its unmap call,
and clear the saved lengths so ring teardown skips completed mappings.
The first patch also corrects the shared mapping-error unwind, which is
used by QDMA as well.

These issues were identified by code inspection while developing the
MT7620 port. With these two patches applied to net at 06fe740f7bec,
mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
and arm64. The standalone pair has not been run on hardware. Earlier
WE826 tests covered a larger MT7620 integration tree, including active
teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
or DMA mapping failure injection is claimed here.

Codex assisted with analysis, preparation and validation.

---
Gleb Pesin (2):
      net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
      net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)
---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



