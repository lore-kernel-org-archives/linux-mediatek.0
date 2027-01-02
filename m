Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0FE606A6AC
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 09:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J96CAV2l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHNMLWvx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xo1gLqEikVXae2DedCfKoEDtc7TOMQC9COXK4RAJbmg=; b=J96CAV2lRLbtfdVG1eV0qnZC8k
	tSiZB+XfpiISFfcLPNlqHoOBL6ChNflurHivUmzSui5r1SF/Q2ITnLqDuq4APfmkFrRFzevCtBaId
	8tkwi8aSIRuaOVve2MSoFwOkRldKdyJH1RjLtD8crysdLxlm0o25bVk9mMvjjOnSZY4hx+wUFHz3s
	uG4pcBDvfQnii4ilPh6Bk60FLAavGERmRuMhT93mnPhmAJJAih9TRfMGdAdcuC5UXi1lXdYZCSkOy
	x3gPf7amYtQ/Hv0WbjvhOfHr1bBUGEpW9veiiYZbGdXvcyZWqwzG0AGREi88zA7PWEzP1p741+aZ5
	9jYt4YwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvtu-00000002JeA-3ZLq;
	Sat, 02 Jan 2027 09:59:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvtt-00000002Jdo-2fwv;
	Sat, 02 Jan 2027 09:59:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2582B4176E;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883989;
	b=pqMkTD1IAPUiXslqex+dT3iKFwxwS4STzijC3+weUL6AbM/2HrpJZDlJyB/vLwkNDubH
	 lB3jT25qVPiAw980aNWbwnjnuIfYUBLZyCbJ/COGYv5WbPAjRVcRddp80wpJTA6+mymrM
	 Mkx52+2k6vXF/36PAvHe99vtjSuuYl0+ZhCb1TZevlaj36GLrRUErimmgDcDYfOXvqjCN
	 pM74b6MVhzKvFpTGRF4JDUc5sxBI7JSQZZT1PVt/v33cyzI/re3Ovc2+f5ApfJCoi/ccm
	 pEay5DQx5IIcZ2pLvLaq0TV3x9YOohtqh2slQSj+eRVlbxyigbXyr5iPq252wA0LrQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883989;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xo1gLqEikVXae2DedCfKoEDtc7TOMQC9COXK4RAJbmg=;
	b=0+APDiGTvl5si0buEK5IuBhuy67vXaNoTfgoYfJcBO+5e8yDl17lw+4JrYBftK9ZvRAB
	 nNobNIOnVW/CemL3jFWZEJ047AcuuO5SqaDWi5slWdc7kaSLN7TP8X4EKrL47hdCJ6ldv
	 98DUQJnStZOv9x1k0tu/jg3DRTmOgzOJUDSU00f+mDZClvHQ6oc9/lHS3LS9I+rzGuOXp
	 GLSyQ4m4SAc0Yii9C42S0ojItNwZ7TXHQFtUboCi62tTraJGQ4waun3o0ddy/H5VOt4Nl
	 vAZjdUN3DYTGPhp3/qCx1mydcic6J5Af83IlyLfJ1wngx4Yp4JalfWg2MqfxNdqGifw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D7FA1F000C4;
	Sat,  2 Jan 2027 09:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883989;
	bh=xo1gLqEikVXae2DedCfKoEDtc7TOMQC9COXK4RAJbmg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UHNMLWvx1Hb4NVzuOD4F96uawOqawupCKfW6wmhofvkr1fVoDhkc8gsYYRznwFluk
	 nH5ShkasYROi2BGVJqBMTON6fgMIjo3gN/WhAvBKg/QeEvnLNJ3QNqprDuXhoe2FCH
	 +FnNuX1vNJQSYy79ihJ8yGUtT1sgTiAwRggiCiXQbMCJh/3Uu6FzHjPOi1NJSXjMCk
	 2UnRlxZ3AIEb+PRLyxGQ56HWlgpyJrb2juf3lJvRIBjoRaq0WEeieq1pUP64otRr9X
	 AUFN55BXYWrfGL8L9rRJM5QG/Bdw0b+V8nLcRuB1EcCUqA/K2dY3Goo0T9K47NSuti
	 6jF+CXvttH7Xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2FE359520;
	Sat,  2 Jan 2027 09:59:47 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net v2 0/3] net: ethernet: mtk_eth_soc: fix stale and
 unbound offloaded flows
Date: Sat, 02 Jan 2027 09:59:44 +0000
Message-Id: <20270102-mtk-ppe-flow-fixes-v2-0-f1dba0cd65bf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/31OOxKCMBC9CrO1qyQIopX3cCgS2EAUCJNE1GG4u
 wn2dvvevt8CjqwmB5dkAUuzdtqMAfBdAnUnxpZQNwEDT3nBeMZw8A+cJkLVmxcq/SaHRX4qz1J
 lQjUKgnGytD2C7wYjeah+pHvKO9U+xkWZFI5QWjHWXaQkhePgvLA+Fmz5M4/CTjtv7GfbOLMt9
 d+cmWGKx0ayJk+poJKu7SB0v6/NANW6rl+51KHq9AAAAA==
X-Change-ID: 20261231-mtk-ppe-flow-fixes-65789bf3afdf
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883987; l=2735;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=2klmgGFf9YP5uuH8m5dj9Qs4nUof2gLt9QOzazIVG1U=;
 b=kMlzqrk5BA443LiReWwQMtQD2nhFk5YlCYUYwA1T3IVqguVrQMHMnLaQzzI3nGbCb9OODN6Bx
 Gvp5tYDxQU6DPmXzBMMeVUgKcNUNZ0DVz7bur5HjTYWMju7r3XdeukW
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three fixes for the flowtable offload of mtk_eth_soc.

Patch 1: flows that are still offloaded when the flowtable is deleted
stay in the PPE and in the driver's table, and new flows that reuse
their cookie are rejected.

Patch 2: lastused is computed from a timestamp that was never written
for a flow direction the PPE has not bound. On 32-bit kernels one-way
UDP flows are then removed and added again every few seconds.

Patch 3: a flow that the PPE has aged out is written back as unbound
when its traffic resumes, and stays in software.

The series was compared with net/main on a Zbtlink Z8102AX (MT7981). The
bug of patch 2 needs a 32-bit kernel; it was seen and tested on a
WE826-T2 (MT7620A) with an out-of-tree port of the PPE code to that SoC.
The numbers are in the changelogs. The WED part of patch 1 is only
compile-tested.

Patch 1 works around the flow block being unbound before the flows are
destroyed. Other drivers that keep per-flow state may see the same, so
a fix in the flowtable core might be preferable. Comments welcome.

The patches were written with Claude (claude-fable-5-2,
claude-opus-5-6).

Changes in v2:
- Patch 1: remove leftover flows from the release callback of the block
  instead of on FLOW_BLOCK_UNBIND, so that tc can still destroy its
  filters and keep its offload counters. Track flows in a list per block
  instead of walking the whole table. Cover the WED block callback. Do
  not access PPE registers once the clocks are off. Read the counters of
  a removed flow, so that they are not added to the next one in the slot.
- Patch 2: check the bound state and read the timestamp under ppe_lock.
  Correct the Fixes tag.
- Patch 3: keep the slot of an aged-out entry, so that its last counters
  are still read.
- Update the test results.
- Link to v1: https://lore.kernel.org/r/20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: remove offloaded flows when their block is unbound
      net: ethernet: mtk_eth_soc: report lastused only for bound flows
      net: ethernet: mtk_eth_soc: do not copy ib1 from an unbound FOE entry

 drivers/net/ethernet/mediatek/mtk_eth_soc.h     |  14 ++-
 drivers/net/ethernet/mediatek/mtk_ppe.c         |  35 ++++++--
 drivers/net/ethernet/mediatek/mtk_ppe.h         |   1 +
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 111 +++++++++++++++++-------
 drivers/net/ethernet/mediatek/mtk_wed.c         |  21 +++--
 5 files changed, 135 insertions(+), 47 deletions(-)
---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20261231-mtk-ppe-flow-fixes-65789bf3afdf

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



