Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA5D606A699
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WjkpD/8O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUtyBKZL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CDXlrQeGQBowGbshtldBlCcAlvP80/2blqyiT3sWdMY=; b=WjkpD/8OjKTlMT48RcamBGP9cQ
	tXxqx81/wrSCqoWwoxWjDIpKIcJXNE8P5dWrIEyuWCl2umxLiSOWb2Tw0o6YmttOC2OnhQt++lh8i
	o5GyWRYAm6ux7YxAKeI2Q7VkL9Oovp8ZwrOF+imf2wWKieLQUICrFVfimUVS9ys/Fm/Y/4ilnF/Pf
	fXRGrKwCxLH22JTW4VWNTv1ef5oI51OIyNFgWBugF2k3KbXB5MkW1/An9gZSmXr4IahsL3LNQaYaJ
	qU5yLl2ZE5xQm9pz6hHCQOjEaK8P/q4+xvD3Xa98XYO15blx2VGdbGotD9F+YsFlwE8ukqjZ+HDND
	4zCEzpMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1F-000000049ce-3HpE;
	Sun, 13 Dec 2026 08:33:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0y-000000049Ax-2vwF;
	Sun, 13 Dec 2026 08:33:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 749F6406F6;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=Ffqapy75PUZGXEuu1i2PqWp/CudrulaQDIelQOQns1zUBVfw3DaOwKzIxGTPnledzMtd
	 /YJbIV7wQYOAyAv0pmm53/gM5LJ+IIPbHsYI3oDf9cjb7VCRGT2dpWRv4MXQiOxAFQFOC
	 V6C2sDbG5/SmiB0p0LeORAXo0tWrTAt8P9quQ0mCaTTiYXBmQl6SrHrqjZOEPwRZzSViq
	 vzDSrVF0EZla2o+vxd3WPhZiIPvKvJ6+E2haouWdzIAw6jCMDo9tFlO4nhlP8AeIn4CXe
	 bAxsB9OFljWw4VVPSwYcIKWzA+hHSW0f5sB9X65Gn2KIK6MqrLmg+ALqQ2wRyBgkSPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDXlrQeGQBowGbshtldBlCcAlvP80/2blqyiT3sWdMY=;
	b=1X7wpPk9IxXS84xBuBXc92P1xZk1Mu06DEQhpzb+tQ93QW5iz4RF5rjLy7rzOVSBTzXW
	 36IxgSZ2jNiTde/fBX9YaSBTsVzGh5mSwbcSqnowMN+YS2clD02Q8zZQ6MFoYjIGXBIYC
	 OfSvOBFcmC7ec5sCEAah6datG83LIrGrTn0WR/kHs6UzX/PBkim6t+2I7EjjvjHYDE6OI
	 lb/Zy22zU6iP7Nxg60HtpG+v0aNea+5z3oWiPON4Akd/UMNB9HkqjokTMpepNtYQVySYV
	 /xydtmTV1MGm7hvCDkwsHohI3y/Ui5CVRc1etslNptGipkNMAHZUrY9sgURcTKf9tQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB1C51F01577;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=CDXlrQeGQBowGbshtldBlCcAlvP80/2blqyiT3sWdMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mUtyBKZLG1mgxUiT/VG6RQ2J/YligeMwv5j+pHMse4iOXaL9LtC4spTF6vBxAYfEp
	 hI4ZtGQpA62qIk4dcbvQRP78o3ZSAMYEBJ4fMd1XLrSIz7zbQGOc6gURkyGspc7yGX
	 YOxiJtAE2qMBG/PmySm8m7Y/Ccbitr12tttUI5/xyzKS7ii4CDpPmfEhPNlmmlW/2T
	 fviiqRjaT4e+oQnOhbZQomZ4e6fn8gCgh/lRfrEu6K2EiqVs9Ts7Ytcky2iRjdKXFq
	 wAnfMKL+4idF7ljvsvNOHWS3pe7E1te98WQ4raQ05ujlGMP5PzcoCt2iCOPjRB6KRw
	 tPob81FW0GTOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49ED153289;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:03 +0530
Subject: [PATCH 2/4] mailbox: mtk-vcp-mailbox: Fix the message bounds check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-2-1718fed60012@yahoo.com>
References: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
In-Reply-To: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <jjian.zhou@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=2541;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=FdVJUvvfI3dyFeaJQ8XCqL+cmzBl5eKi4IcPMT6HK8E=;
 b=haczwWDdXtMAyDEgrFZy9osbtLt1hdxpBS+awTJcop/TLUhoqi4i5LE13Fov1qd9HQFx8uJeO
 ZdZNFh6l/45Bi64P24uXhmq34W7TLdwxHlKxPmEGDxokrVxQ+WwyDlp
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The length of a message is in 32 bit words, and its slot offset in
bytes, but the bounds check adds them up as if they were in the same
unit: a message can overflow the slot. The interrupt index isn't
checked either.

Check the offset, the length in bytes and the index, and document the
units.

Fixes: b562abd95672 ("mailbox: mediatek: Add mtk-vcp-mailbox driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c       | 10 +++++-----
 include/linux/mailbox/mtk-vcp-mailbox.h |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index 0732767b906b..e4f40c963384 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -66,10 +66,12 @@ static int mtk_vcp_mbox_send_data(struct mbox_chan *chan, void *data)
 	struct mtk_ipi_info *ipi_info = data;
 	u32 status;
 
-	if (!ipi_info->msg) {
-		dev_err(priv->dev, "msg buffer is NULL.\n");
+	if (!ipi_info || !ipi_info->msg || ipi_info->index >= 32 ||
+	    !IS_ALIGNED(ipi_info->slot_ofs, sizeof(u32)) ||
+	    ipi_info->slot_ofs > MTK_VCP_MBOX_SLOT_MAX_SIZE ||
+	    ipi_info->len >
+	    (MTK_VCP_MBOX_SLOT_MAX_SIZE - ipi_info->slot_ofs) / sizeof(u32))
 		return -EINVAL;
-	}
 
 	status = readl(priv->base + priv->cfg->set_in);
 	if (status & BIT(ipi_info->index)) {
@@ -77,8 +79,6 @@ static int mtk_vcp_mbox_send_data(struct mbox_chan *chan, void *data)
 		return -EBUSY;
 	}
 
-	if (ipi_info->slot_ofs + ipi_info->len > MTK_VCP_MBOX_SLOT_MAX_SIZE)
-		return -EINVAL;
 	__iowrite32_copy(priv->base + ipi_info->slot_ofs, ipi_info->msg,
 			 ipi_info->len);
 
diff --git a/include/linux/mailbox/mtk-vcp-mailbox.h b/include/linux/mailbox/mtk-vcp-mailbox.h
index 16e59d6780a7..8366b47a30ef 100644
--- a/include/linux/mailbox/mtk-vcp-mailbox.h
+++ b/include/linux/mailbox/mtk-vcp-mailbox.h
@@ -11,11 +11,11 @@
 /**
  * struct mtk_ipi_info - mailbox message info for mtk-vcp-mailbox
  * @msg: The share buffer between IPC and mailbox driver
- * @len: Message length
+ * @len: Message length in 32-bit words.
  * @id: This is for identification purposes and not actually used
  *	by the mailbox hardware.
  * @index: The signal number of the mailbox message.
- * @slot_ofs: Data slot offset.
+ * @slot_ofs: Data slot offset in bytes.
  * @irq_status: Captures incoming signals for the RX path.
  *
  * It is used between IPC with mailbox driver.

-- 
2.56.1



