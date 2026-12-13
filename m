Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D57606A6B9
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eP/mUtCX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTMdZgVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f/Orv9uvzlCjcxMvc68cGr9Ewyem6BYvZdNhWYfQFRQ=; b=eP/mUtCXlwYH/X8qEQz81U3Ff6
	ZH9+VZKEE4s6aPCofzgoinmrSEOh3GSypm0BoVr9RDW749ketOQpNc1NlEqriFljniiVNxjTTV2nF
	25YqwCR3pz7KdBJ9Tihhv7gXg7aMDOsNl3ScoQclKRl+iFR0+swAOl4dqMKUl4PjenRN/I3Atl8XF
	RzNwFb1YoI5gMn/ixO19IS7QvKuJYta7YCqRlYOkGNXX8aAV9fDB5fkuw0Oe1RkR3OL2vjOK2Zye1
	e2m5sNKT5TSjNpKq0dOPQKs29fFD0WBmg5qHKfKC9MpxfQQVaCh+0sr7iew8Ffkh/rTMNCr8dH2K4
	3KgxpwbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf16-000000049LF-09IA;
	Sun, 13 Dec 2026 08:33:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0y-000000049Al-0w9t;
	Sun, 13 Dec 2026 08:33:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0081B43696;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150783;
	b=rLZO/80nUE8FuOFPV0v6pxBhwoYyEHPcnTT3xMo72GKZGPNJTLPUPf8hIvb2wb9fqy4t
	 8FmORn0ePCBTSeHiE/5MuJDj3NEiUuJu9q0afyEcvMIDpWQRsfOPLgydISiS78s3cK4+o
	 mkjX/ZaiWDDc2JINI23luBY1HCcxI+IlJ3d7l78FlNBlUdZfv9jtHbOb/Bn149VybmS4U
	 7kHNZNK2QlZkZGibdhDDnp7fapsJbvlRXWlS4ANiZ2VQFuJWS2iOn9y486FPGhleUeQU9
	 EEah9Zz4eTA9p+9uvqshlq20LMcXC6WVRAE5SaZAsIWEJe16DY0f9mVnOa0DsaZvKag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150783;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=f/Orv9uvzlCjcxMvc68cGr9Ewyem6BYvZdNhWYfQFRQ=;
	b=BWKe7POl4HzaemrLFAnc26jNQrCl6uEv6o1BNUxrZnYPV03GrgxlxbMKTheCBdt4reVP
	 ZdVAWuwHjgM124Lj2VjRhF6yeMPsQOJuwPcfzw2Y0wRakXVzQabIlAjnbmra7+Xp1e3+F
	 t/xHSNmHm0N7A2NZ2l+J2HgJNO0gpWT/L0XkL8Cr/dljUGCpUT/mcPg3x2OyJbxvm4odX
	 M0WBqPCp1fvbWmIyGH58RTPZSZXHO+/YlgomDtJCTac2e0I4EQf2rY+eMIwmJmcp4984n
	 AexQOyEgBgBOQOJuu1y1Xy7+XLHCOVujCckoT+zLFAgc3XWgnlWFHZ5eKsfAEpQ7jmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65A001F01576;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150783;
	bh=f/Orv9uvzlCjcxMvc68cGr9Ewyem6BYvZdNhWYfQFRQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lTMdZgVl07+aD12V5nAxhbdcw8/G25EsR9wPh8+1OGNko5AzQfgoszsAJ3GIt2iEu
	 xcfKScsZym1t/ANVKRc9/nB+zvRGNF25kO1IRDPYkR0ISpoMboVw6ovoS4+opFAFSA
	 iNho2KjUt2DNK04sA9/o8lBgen6iz7kdZjZ1NWtB22iRxfRSWL5GBM0q6JHOjAzKcK
	 QNE1XnawunmBTbEm+PDJhpRr2mswkMc2EWJxs/R/9QBwpDJSs86D5Q1ta6ET1jFlc9
	 wOWM9Kj4/2R6GIxYxOm9hLtavhd+LtKJ9lxHvXor8eeyvfP17IxTJ/mdEVVIOGVWvh
	 roQu1ojXffm2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0BF953277;
	Sun, 13 Dec 2026 08:33:02 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] mailbox: mtk-vcp-mailbox: Fixes for the SCP and VCP
 mailbox
Date: Sun, 13 Dec 2026 14:03:01 +0530
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQqDQBAF0KtIrVOQ6kYRryIutP1qBRzoTkQQ7
 54yWT7+cFJCVCSqspMidk26LgZ5ZBSmdhnB2pvJPV0hTjy3d533sPHcrQcPehgLj7yXElJ6kE2
 3iF9gy7r5O326F8L7/qLr+gLx58hgeAAAAA==
X-Change-ID: 20261213-aries-vcp-mbox-fixes-63e5d18e183e
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <jjian.zhou@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=1147;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=6jA/Uq1BoYwsyksWLZGBCRRnmxVMuXt8+1cVIC0W8Qo=;
 b=jkuW8/SKXfE6UxUDbreuZBZ6AxMD29vReNq0tl+TspzUEWeCMDGTAed5Lsedfw1O/BgM3Zvaj
 dbsRNy6K9TeCxdLhoam/a+1vNehUmtuZ87D81lu0GNWbPNptXlaZNIc
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes found while using this mailbox for the SCP and VCP of the MediaTek
MT6983 (Dimensity 9000), on the OnePlus Pad: a lost interrupt race, a
bounds check mixing words and bytes, a TX done poll that spins, and an
interrupt delivered before any client is bound.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      mailbox: mtk-vcp-mailbox: Clear the interrupt before delivering the message
      mailbox: mtk-vcp-mailbox: Fix the message bounds check
      mailbox: mtk-vcp-mailbox: Set the TX done poll period
      mailbox: mtk-vcp-mailbox: Enable the interrupt with the channel

 drivers/mailbox/mtk-vcp-mailbox.c       | 53 ++++++++++++++++++++++++---------
 include/linux/mailbox/mtk-vcp-mailbox.h |  4 +--
 2 files changed, 41 insertions(+), 16 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-vcp-mbox-fixes-63e5d18e183e

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



