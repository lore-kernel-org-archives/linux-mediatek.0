Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C46606A326
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 05:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uV0wmLkR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeCWMSaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sASlnBid3qT3vwJL/ismZTgUaj6eG9rj4NPiFxGEOY4=; b=uV0wmLkRLo+YTus/RinTbGfzaO
	vmHkEScOd9/TzAsZBdzdE3vkAbgdySQLrOKKX7gtNd7shC4qdcvodrP93noUEgShUq4rQBM4gjC2h
	TsQNFVm9QhzdWdYiwvQHhFRFJtdBeFovwArlS6EXHWYrkPWateJ2R99ZerzjrqccHfAY+/RXldNHG
	Thkrpqn6cd/4zLKBJw4zLBJ22FKCYl55BHClAti9OeqUtFT1oNraVYfrY/+PpbDlNMHuL40pZkoGc
	muBn/IxIdAVKjjkQHNoH/XJgOKSQkg30QtRB/2RQkj275owjIq8DwmKSuEwP3VcvUJvoEe7XLSQu+
	2GFnrKsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKns-00000009dIh-42d7;
	Tue, 15 Dec 2026 05:10:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKnr-00000009dIL-2iyp;
	Tue, 15 Dec 2026 05:10:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67B354471D;
	Tue, 15 Dec 2026 05:10:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311419;
	b=gSpCSZoJff3+gLfz7YgDR+bVFXs7ebh94cL+Pal+IIWN80gMitrkf94tJ6vDKtDyXDUV
	 6uaP/AAo3T3kSE1U+3HwZcuf4FqXo/yoqepKGiuhNSeAIvIYMPjjFjXJte/cYw2zbrEIr
	 DVs3IoZMTuNIyvwIYpBwBHptL4G/KL4aA4QUtXcen3vtIAbv+6YX8zkAfVVDLYkCEc3eL
	 Ul9I3LY+6uazaZLWzfujGx93XUQnwuxlnJTsMAcbnIKGWWghlRMthXX0V5p9Ii00E9Qy0
	 YAqPCKzKFC6QuAIBPRkDCE+y65FsYP/Tm6DDC4myaj2llTgiAOUuLB5CC0DkBPY8IZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311419;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sASlnBid3qT3vwJL/ismZTgUaj6eG9rj4NPiFxGEOY4=;
	b=pO+L3LEwEwFrMsxQl9Q7Fb4k+svH15nDsMF49q29UkY7RXptyKjqVMasZCd4dX9axsTW
	 IzxCs/BhawkChQGM51rCSPXuChSlaOKkOTWCO0TsfxngrFba1g9DllKoNF/PdSyLDEpuq
	 qZMGj+OhP9yVMA1sIL559dJM6mdglwAYfKac0AR+x4YU/NpfUAcYqr6U00dt3AqQ32aSv
	 EZ0m7isSlPqR4fxEj1jgxC3HDa3EzriAx2tSQaBek7A6mH+juR2RvqpXhH06utReD+sgu
	 fur6RPTma9yFLhwROr+jZlNUEG8ViHzXHkeGEX4cmqVc9p5UsStSOBX01Ju2a/BiOBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C754D1F01564;
	Tue, 15 Dec 2026 05:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311419;
	bh=sASlnBid3qT3vwJL/ismZTgUaj6eG9rj4NPiFxGEOY4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NeCWMSaQyDZtEHUQr+s/9cGCovJ/IqI3JiArUJt76uQRE73Vvi02I3ZefSjIg+KDE
	 YI54fViPqGrDgWqVtrmLcs6Zu8R6gUCNsfJJyDBJ/iXVafbzAHPp+5NJGY2JT/ooOu
	 OBL58dkR754bYPdKMEkQxmn86AGkJzeEMIkjperVNEKQNPiKsIrzlnv5OCqxUPpr9K
	 tZbsJc/aHenCQK5jS8BHnebXe4Ic9/38eruPGnwh+q6GUNd3LaMgtf0xWmM6xUksRw
	 e8n1cE+V9AGwoeuEIrDGaFJ55PC1OP8mtk3HHqiQLbAoQPLu67BcXH10DHm27dLffs
	 caLLoVctqOnbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A9A053F96;
	Tue, 15 Dec 2026 05:10:18 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH mt76 0/2] wifi: mt76: mt7921: check the length of two
 firmware events
Date: Tue, 15 Dec 2026 13:10:16 +0800
Message-Id: <20261215-mt7921-event-len-v1-0-6e0a5dcb5277@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALjLIGsC/2WMwQrCMBBEf6Xs2YUmhRb9FfGwiRMb0SjZWITSf
 zfRo8eZefNWUuQIpUO3UsYSNT5SDWbXkZ8lXcDxXDPZ3o7GmoHvZdpbw1iQCt+Q2AcRmUyPMHi
 qt2dGiO+v8kiVHun0a/XlrvCl2RrnRMEuS/Jzq/68badt+wCdgGvpogAAAA==
X-Change-ID: 20261213-mt7921-event-len-cfaaa710ef3c
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311417; l=1003;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=3AVKiFBzo5Ndh+9hcW6xe+DVfUhXlM79qTbY+eijQGM=;
 b=Mgr3swel/Odm8e2ogeIQYU5SqKF78QUvCz58bVTJJ0Nwh8gxYgGm1izqmxtn2aZO6NCq0iQju
 dwUGbtS4k74DUwSATbFrtlO3LA9vMOzI1kf9A/rsWLTHEdtWoHqxzcz
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two mt7921 firmware event handlers read past the end of a short event.
The patches are independent.

Patch 1 fixes a bug found with a CodeQL-based static analysis tool that
we are developing. I noticed the bug in patch 2 during an LLM-assisted
review of another report from that tool. Each case was reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.
Compile-tested with W=1 on the mt76 tree.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (2):
      wifi: mt76: mt7921: check each TX free entry against the event length
      wifi: mt76: mt7921: validate scan done event length

 drivers/net/wireless/mediatek/mt76/mt7921/mac.c  | 7 ++++++-
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 7 ++++---
 2 files changed, 10 insertions(+), 4 deletions(-)
---
base-commit: 7213ecd92918a5624ace604ea462e68821a5975b
change-id: 20261213-mt7921-event-len-cfaaa710ef3c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



