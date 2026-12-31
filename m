Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98FE606A69E
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 19:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ny2z0T/m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKApaY0m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4rx2JLfnXd8QgYuzrl9ZB+DEnEUdYgv0eiwUswZRLTg=; b=ny2z0T/mDoYY5ERDZsPWU/zx9r
	7e7S7hbgsyDeJ+UGdHROOOSLTiRcwl+vjicMj51ude9dC1SFbJ69S2WfdKnajrEto8vQycUgGAVdX
	O32k4Riu4aGOvlpW5AR2/jUuQ+p/Z0DLpyV8gx7FUgRzaOn0Z+PxQ4YzZZQSZIgVJd6cqi34nKZMg
	8Z07r1anoIpTRJE8rUDaqV1VVhA02/7hWIGbkc6j6Ba4H6rzv5AGsNjj4kZ0r2Y7K3NBp2r30Eg3v
	oG6Gae25n4ZBfBck4YoFf+3+CbesLRKXsro3ElWe1neQcFsuyB2wMRmtMMZvoObJpUmrPbAVVkdIz
	85jHbveg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLRk-00000000ROC-2702;
	Thu, 31 Dec 2026 19:04:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLRi-00000000RNF-2R2i;
	Thu, 31 Dec 2026 19:04:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08D0160CCA;
	Thu, 31 Dec 2026 19:04:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743857;
	b=Zk/goKJoQiDPoTK3nYhwX348VpbRiEbp4g64ecBvOTdyyNPWvZUo+/tYwBH6it/LVzrp
	 hSrsERqmdUNwoZ1/E+hMRCRsLqbB7GFgXjPj2OAlOeSnL0vOLc8wbIuvQYW+LJgaqU19Z
	 +mcJQgBWmdcmpTnfJNdbiT5QM81YYPyXP1Gy00OoLABkLMlDNPqkE8Rs4ktwmk/0h2+d4
	 bhANJ4rI6B+UXumn9eF12baQ919uIXg3LsnPvm8xyo5X1zD6WQRAOgeyVJi2HcPIoitr8
	 hDUn+mI6BfSFtVZHMJGdDxPY1jZ/YV3B0B0vmyiS7MRIJBzGze7QPcDlYQWHKzv7aVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743857;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4rx2JLfnXd8QgYuzrl9ZB+DEnEUdYgv0eiwUswZRLTg=;
	b=ZoAB5HPU4UtjeYMzzK/BktARTbKf/UqmQxocY2P1ivZmLnZ8bVbhEUn4nz8Wcm1eDnxm
	 37U0EbPO93mkFzM0/MSs8bvb5TKQLQjPOR0uTekoYDOoCvj4E2BDcP9oMcGA5FPA9rSv2
	 C1QfzUg3G7BmcmPKHqDgwKgsDcOvmty2/OstIQ212imSzPgUXaQuvL4d9yj00r1SSthMQ
	 JV11Ifvnuwjqk6dVHp4rFBW041zk19HtVFofgX2G7D9S66M6vMz9jvZLvRfkBXu4B+ow+
	 VfvGEgVuTKAP7I4AwqhMEbmEPzzWYZA0sAWoyFl30nsB7GDIao1rB+BxovCj4UyjPyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F97C1F000C4;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743857;
	bh=4rx2JLfnXd8QgYuzrl9ZB+DEnEUdYgv0eiwUswZRLTg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jKApaY0mQc3IE8/x+/zibENw4iyRmQFSAD0ORCXZbrin1aur9pWyZjwfsBaIBJ+D1
	 EbnF+BnJLs5XeP6bMZebkoglVtNd+Hw9AGcblCBFNUpmYIgavvnpkrtqjX5JrHEw8e
	 RmisCWzh6Zc0w2dKRr7xMIYKMbHPkl/BRn5JJ+12qQYcybMHnH5vv420Eg+rzRCpsU
	 tGDnOV73Iqw5PQTnIygLPAUstw1YzVnvBw1gQabpG9P7GdFCfEkdGYgTNEF5Ed/B4X
	 HvJluOoOVXO+jpQ2FwHVE8bvuRm1rAx4O0DILQgCQq7f3H+9mHhVEHWWP3a+kUCIn4
	 4E3vewjMrmFUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEBCD54E53;
	Thu, 31 Dec 2026 19:04:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound
 offloaded flows
Date: Thu, 31 Dec 2026 19:04:13 +0000
Message-Id: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yVN2Q7CIBD8lWaf3WhprMevGB+ADhYPSlg8kqb/L
 ujb3DOTIHkIHZuZEl5e/BQKaVcN2VGHC9gPhZPaqL5VXcuPfOMYwe4+vdn5D4T77W5/MK7TbnB
 UijHhZ5TeiQIynf+iPM0VNte5GjNawCbpYMcqGRSwlqxTrgd1n5blC1dMgGyhAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743855; l=1890;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=AFDTl+c319T0rIOs13obBb0kxAZeLVJEFMp+jezd0Ds=;
 b=FnbhcI78k+08nxq9NK/80Grc3uFz34frxfoAMGDdwXdyVRDDXBdIS6DmUfhwqKPkGSGiqgVsW
 R9lnJujBAzKCBYa/udiL/xbt4op/AIgd0ihEZ6UKs3kpW1YvB7rIQ+j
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three fixes for the flowtable offload of mtk_eth_soc. They apply
independently of each other.

Patch 1: flows that are still offloaded when the flowtable is deleted
stay in the PPE and in the driver's table, and new flows that reuse
their cookie are rejected.

Patch 2: lastused is computed from a timestamp that was never written
for a flow direction the PPE has not bound. On 32-bit kernels one-way
UDP flows are then removed and added again every few seconds.

Patch 3: a flow that the PPE has aged out is written back as unbound
when its traffic resumes, and stays in software.

Patches 1 and 3 were compared with and without the change on a
Zbtlink Z8102AX (MT7981), and all three patches were run together
there on net/main. The bug of patch 2 needs a 32-bit kernel; it was
seen and tested on a WE826-T2 (MT7620A) with an out-of-tree port of
the PPE code to that SoC. The numbers are in the changelogs.

Patch 1 works around the flow block being unbound before the flows are
destroyed. Other drivers that keep per-flow state may see the same, so
a fix in the flowtable core might be preferable. Comments welcome.

The patches were written with Claude (claude-fable-5-2).

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: remove offloaded flows when their block is unbound
      net: ethernet: mtk_eth_soc: report lastused only for bound flows
      net: ethernet: mtk_eth_soc: do not copy ib1 from an unbound FOE entry

 drivers/net/ethernet/mediatek/mtk_ppe.c         |  12 ++-
 drivers/net/ethernet/mediatek/mtk_ppe.h         |   2 +
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 118 ++++++++++++++++++++++--
 3 files changed, 121 insertions(+), 11 deletions(-)
---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261231-mtk-ppe-flow-fixes-65789bf3afdf

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>



