Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A832660A2613
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 16:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V4BnlNsb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMkL/awH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=R8dABt1iAAkVqlsjKbdIZSI8yUmpg3uUacYm6OtprFQ=; b=V4BnlNsbBXieiVffeyUwfYiJml
	jv9V7/MToEHbpmt8ZaORLBm6J9yCEaqO1I0NjQC3BTg/Qh0R+L3JWsfp6khSz6GpThoH/+OJa1sKG
	p1kklNwrz5sl+tJE29bvGW5DJlw6P0IqS8ZBr6L6ll8cTtvCkJG7IhG17VIdK/iOmMSfGk94Aqj8j
	nWKSaWa+PTl8w1Onuk/nOSxv79nwpdxvYdZgL8W1tkRHFU4x9W9QObo4Wo6TuYs/B1ityfUe6mhy0
	T9omvHrcyB59WnELnTUDVvi275DTVdhZLxC4bRjtvWmFMRAA7hCBMxx75u2z/LUqAAJi3gYURSBVQ
	BtOw++VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgZ5-0000000FrmG-16Kj;
	Thu, 10 Dec 2026 16:00:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgYy-0000000FrcD-3377;
	Thu, 10 Dec 2026 16:00:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59FA3446BB;
	Thu, 10 Dec 2026 16:00:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796918408;
	b=qirllMyRWck/YMn7TWe2IRVSkDqnasxnnjInAsE2CrYow8is9j3oS6//BQZ26olAAl0S
	 vQ6DrDOVeuPIX/kpsT3q0kw0OOmcVdQeSgS0xeByACTQWfloUA5WW1wlPJ/DsZdgn/Cz9
	 Sue9STfSSXPLfK4CieUxiNDG2zgB5krHughfI8bOYTz46uLhXGrf7h5Fl7xxEr/ubvj36
	 GLbgmDC+dcwA99n07bFos/+j5wF1T1dY2NEXd2+VgMNNz51KMM93zjgF7XL0mjCjI8+gP
	 tmzUbyY+adNguDE6EZA9fNnEx6pDhVbxz+A61fM7fT5eYdOS9zfM2hU9OhiqUIHbblw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918408;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R8dABt1iAAkVqlsjKbdIZSI8yUmpg3uUacYm6OtprFQ=;
	b=lvkNjZmMqhuYkBpAblWbJMPKtI31cxeodMZ3NN/GHkGA8xT0Xa/ECcZHCBz69Suv3aJb
	 bVSBnbJqnkQEkXoWmZFSIE8+CVYyBPMGXfZIfJMiV195Mv369G9gPVWfozDFRZfm5zmh0
	 mVf1Q+a+oUcsNJ0DyqjXhTkUN4PPhQXaMivs+hh08FredCG+yRI+ZUp3sZ0lijZT//KUp
	 zdDioRR/mJXOgtzl4+Jdavv4onNDujo4GbHd+bQ1ySm4IhjOl6rTioglQ+FYxLcV7Rt8b
	 vRyxr7sEWcDfVhr/YEhA3YX7Pe3teiibw6zDZFwC40y9bFQBQpDvAdp+8BoMVxV2leg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B70821F00A04;
	Thu, 10 Dec 2026 16:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918408;
	bh=R8dABt1iAAkVqlsjKbdIZSI8yUmpg3uUacYm6OtprFQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oMkL/awHhkSSWcolLLKvSuNzzjK7H9q4rZ84WpPrwnQ5+OUDVDAirMly/cPsPLinx
	 pc2Sag3XWgIz4FcS/WbJ7WKhnJWDRD7E8M5LWJOn/t5xxbyXPk5T6b5Y0S+0YhFt2Q
	 njKUHUcvhXmofQVdDbPoLTl3oDZf+jV0Jg3kRZluiqhzNaCpf0z5yb9xl8jrI5DpHU
	 3/GFs/paCcWnmLh3kinbTkFGfb12hvH0MC1dtotSMOnmCaK417mZqfl/agHSynK8BQ
	 dhn64CGdYmgWABeG0E7W4n5zlrDG0QEqqZnkU/9BjnoEa/NsV6bgLpRyVrdnY6edIH
	 xRgm641VzxduQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 308E652164;
	Thu, 10 Dec 2026 16:00:05 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v3 0/3] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
Date: Thu, 10 Dec 2026 16:00:04 +0000
Message-Id: <20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OwW7CMBBEfwX53AXbcZykJySkfgBX1INjb4hR4
 4DtRlQo/44dJMSNHmd29s3cSEBvMZDP1Y14nGywo0ui+FgR3St3RLAmacIpl4zTGoZYSU4BY4/
 eYQTfaXgea1VXtCiFxKYkCXH22Nnrgj+Q/dcue/nJ4TWS70cg/LYn1DGX5HOrAkLrldN9th51m
 w4hRT1ewrMsh3sb4uj/lvUTW1r+N3RiQEGIVvCSGYnSbI+Dsj9rPQ7Lrom/wpo3MJ5gWDGhWV0
 WxlSvsHme71Pfc+dlAQAA
X-Change-ID: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918404; l=4627;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=ZY6ByqjdsO3veNWMTkZjxSkQvgTPfqTmwkm8ZKJ5iLY=;
 b=2jiqgRzIBiOSSNfrhRiWfXtagIj3iTBz+ToCnP9qZ4ThPhwQ0ME5NtBE9/Z+iqLsiPQQbCX/S
 yDQcX59GEInD0/YSLPhie92G0gmC8+Kot5swO6tR7Fif2mxvqtzfisp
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT7620A and MT7620N use legacy PDMA descriptors and a single MAC
connected to the integrated switch. The switch owns the MDIO bus.
This series describes the frame engine in DT, adds support to
mtk_eth_soc and reports CPU GDM1 errors and good frame counts. The
conduit uses software traffic counters. TX checksum, segmentation,
switch tagging and PPE are separate work.

The series applies to the mt7620/fe-prereqs-20261208 branch at:

  https://github.com/dormancygrace/net-next.git

That branch starts at net-next 32f501970f1d. It includes Ho Jie Feng's
PDMA index reset and clock mask fixes (patches 1 and 7 of the RT3883
series [1]), the two PDMA TX fixes now in net v2 [2], and three local
changes for RX checksum toggling, probe cleanup and MAC removal. Alex
Guo has posted a fix for the overlapping probe cleanup path [3].
These prerequisites are available on the branch for testing.

On a ZBT WE826-T2 (MT7620A rev 2 ECO 6), the CPU GDM1 destination
read as 7 immediately after an FE reset. Setting just bits 2:0 to 7
stopped unicast, broadcast and multicast delivery. Setting them back
to zero restored all three. No other destination fields were needed.

The Ethernet binding and the WE826-T2 DTB passed schema validation.
The driver object builds with W=1 and KCFLAGS=-Werror on little-endian
MIPS, arm64, x86 allmodconfig and x86 allyesconfig. On the board,
the DSA user ports passed traffic with RX checksum off and on. Closing
and reopening the conduit preserved statistics. Both ports then passed
traffic again. Valid UDP checksums were accepted and bad checksums
advanced both the hardware and link error counts. The FE also rebound
with the conduit up and down. An instrumented build exercised probe
unwind and a retry after reset deassertion failed. Runtime coverage is
limited to MT7620A ECO 6.

OpenAI Codex (GPT-6) assisted with the binding, driver and statistics
changes. It was used to check review comments against the submitted
base, prepare the edits and run builds and board tests.

[1] https://patchwork.kernel.org/series/1233007/
[2] https://patchwork.kernel.org/series/1237192/
[3] https://patchwork.kernel.org/series/1234587/

---
Changes in v3:
- Constrain the interrupt name and rule out unrelated MT7620 resources.
- Use the integrated-switch phylink ops and avoid the NETSYS status
  register on RX. Use the zero-initialized PDMA TX destination.
- Balance clocks and runtime PM on probe failure. Preserve DMA mappings
  until reset succeeds and program the three-bit GDMA1 destination.
- Use standard link and MAC statistics. Keep only the checksum error
  count private and serve statistics readers from the cached totals.
- Link to v2: https://patch.msgid.link/20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com

Changes in v2:
- Use maxItems: 1 for MT7620 reset-names. The common list already
  specifies "fe" in the first position (Conor Dooley).
- Shorten two comments and wrap the maximum RX length call to address
  the netdev checkpatch warnings.
- Link to v1: https://patch.msgid.link/20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com

To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Gleb Pesin (3):
      dt-bindings: net: mediatek,net: add the MT7620 frame engine
      net: ethernet: mtk_eth_soc: add the MT7620A/N frame engine
      net: ethernet: mtk_eth_soc: report MT7620 CPU GDM1 statistics

 .../devicetree/bindings/net/mediatek,net.yaml      |  55 ++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        | 380 +++++++++++++++++++--
 drivers/net/ethernet/mediatek/mtk_eth_soc.h        |   9 +
 3 files changed, 417 insertions(+), 27 deletions(-)
---
base-commit: 16442823c8cff3db0768358c89d0f44bff5f2ea5
change-id: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



