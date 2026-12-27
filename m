Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C231F606A320
	for <linux-mediatek@archiver.kernel.org>; Sun, 27 Dec 2026 04:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajojshcr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLzITCt3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aBRseH8z/neRtsa3rsqtzzQ4ZaKn6WcZlB36mwLtpb0=; b=ajojshcrzAXkRShxjFm6q1s8hD
	d4/KuX+RsS8RTc84xK1cn5w3ZKmqpyz6chuxNPj6SuIyspYthovl+8N1jqodNvuPRashIde3s4N1Q
	4Wt0fFSwfUkY6d/ZkpGtdlqBOe/E2hewWk15wnDG9iwNLsIbZESixhWl3koP6zFvHyezG3Ff2oZ/5
	XLEIEpZ9tr4UrCzkIjtgf0TJ+3ugAwQXTC1M2sZuWP41A4PXPKMu52epw6FyMQ/N54c/SwLDdB2BZ
	+M4cpdAKRC82rsG1L7rJ6h2oNCHYJvLVj/moogpO2OO9FCpkwOIWYgRDVSNXq4iy1A3zAnc7KtXCT
	D8YUtk0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfRu-00000000QuY-2Z38;
	Sun, 27 Dec 2026 04:01:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfRs-00000000QuH-3kf9;
	Sun, 27 Dec 2026 04:01:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14B0941976;
	Sun, 27 Dec 2026 04:01:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798344092;
	b=byZphylTQ4zVyTugvP/5OfJ4rPfrB6SYCIQIw5I9oEn1Mms3teoOfl8ZG1L3uQq7n+s4
	 Rc0KwGbSSPWRNI0WVFPvqqiRN3uH6Qg4546DiBW6wpwi5FgQWmE6AGFoZldVwufzUmXdM
	 XgTSSD4aX4TGxaiAgSqaw/IhL9Aj/iWN4bxpWqNNxIY19oSweoAXpvyDx2QmYvcyKPTt1
	 trm22KwvBz5i2XD2JTGjni8b2XaLdVlXVpBvaIpabJwNdICBeLEin3RekgPCdRtr/Nw3n
	 OfrdRW7KERCLLFXst7QgbsjmtYhDmqcpfzsUTPrwTlm+rjeu9VEI+o/zVPzXkteSOOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798344092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aBRseH8z/neRtsa3rsqtzzQ4ZaKn6WcZlB36mwLtpb0=;
	b=3GuQrg+8x72qQNUR3jh8WtfDG1mvM5aQjrRAVJ48plkqhjQMnRs3/FhUcZFQyveJGWUz
	 neMvwAVPwbxL8u1UsuDCGRst9I1MlUl5LQK5I4JMAbUpadznLt0m22q1DuUpg2tf8ura4
	 dywMHRpVGLXNkyzMXefwjfgGQllEFNZStakokBwTdO2b5FOixtoxmgqasGepNmROoriQw
	 v8MTNACIZAPcJxQbhOBctQCvbdrht0jjHdgADShjKNoLPwIgMgybMDG2+5IeyAywgAwX6
	 +scFIFROR88y1DagchNc9cPgazBXthQn3BBYRnWKz0OmiqXTBfmUzgMVffKjDt4NvLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 741EE1F000DB;
	Sun, 27 Dec 2026 04:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344091;
	bh=aBRseH8z/neRtsa3rsqtzzQ4ZaKn6WcZlB36mwLtpb0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CLzITCt3MkEQXfeewSizo4KG1eju/MBLx8Gn40jA9QFXwZTVpGj/V4b+86kM55w7m
	 +aMM5/3tq+cxJumjlfdKY2IQ31J/Dqm+qLrRaVdpBd1RscsTgro5Uesa0DRmqC6Vcn
	 1AxCIaS5GSRzCm0D4jR+X9UPnOw6AjI+HvD1Yx66afw6+PxVTIXelwPLMLrx6e8ZYt
	 03+nPxR+vZuE53KJFv7ly05CCDDqqkiG8c7BHJdxhOnyJqq8B9FX+Ro4Qj75f/1LVI
	 3w2SnaCJ2JzU7to1kAOvB2h8m3LKRS6+KtKUkKatXSxCZ8E5/587wnbDOaED3uOtWq
	 1Wjvdhf7a/SEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F3C1F57F01;
	Sun, 27 Dec 2026 04:01:30 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 23:01:32 -0500
Subject: [PATCH] iommu/mediatek: Hold a reference to the cached groups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDugIyTgVaSL1IzpVJJIYkQQ7
 960Lr8H7z8hcxLOMDQnJN4lSwwV3aOB6W2CYxRbDdSS6ogUSvS+oGcrZuMFXYplxcQz9qSs0rr
 XxhDU+1pHOf7p8Xk7l9eHp+3Xg+v6AmfNkN98AAAA
X-Change-ID: 20261226-iommu-mediatek-group-ref-326d67737aa2
To: Yong Wu <yong.wu@mediatek.com>, Joerg Roedel <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798344092; l=2353;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=tfrwnxfMLgs7OrH8jSFGvfbTPdwxDysEOXtK1dpvzSU=;
 b=v6lNh0HDk07xer3NVy4wrXUum1kYItHGNsnXuWtms1gDOZrFkLgL7gmZoyZI9EUybhwMCiAqo
 Xg8MInytNtGAJQezfc1XGpiJdXZCAa6ZAVn53mSH5EKUCqPXGxJAgNv
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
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
Reply-To: mattcabrices@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Cabrices <mattcabrices@gmail.com>

The driver remembers the group of each IOVA region in m4u_group[], but
the only references to it are those of the devices. Once the last device
of a group is removed, the group is freed, and the next device of that
region gets the stale pointer:

  BUG: KASAN: slab-use-after-free in iommu_group_ref_get+0x30/0x48
   iommu_group_ref_get
   mtk_iommu_device_group
   __iommu_probe_device
   iommu_bus_notifier

This needs a master that comes and goes, such as a platform device which
a driver creates for one of its ports, and unregisters when it is unbound
or its probe is deferred.

Take a reference for m4u_group[], and drop it when the IOMMU is removed.

Found by unloading and loading a video decoder driver, still out of tree,
that registers such devices, under QEMU with KASAN. With this change the
report is gone, and the driver can be reloaded on an MT6835 tablet.

Found and written with Claude (Anthropic), which also wrote this
changelog.

Fixes: 0df4fabe208d ("iommu/mediatek: Add mt8173 IOMMU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 drivers/iommu/mtk_iommu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
index 0e03959..3eb3598 100644
--- a/drivers/iommu/mtk_iommu.c
+++ b/drivers/iommu/mtk_iommu.c
@@ -990,8 +990,9 @@ static struct iommu_group *mtk_iommu_device_group(struct device *dev)
 	group = data->m4u_group[groupid];
 	if (!group) {
 		group = iommu_group_alloc();
+		/* m4u_group keeps a reference of its own: the devices may go and come back */
 		if (!IS_ERR(group))
-			data->m4u_group[groupid] = group;
+			data->m4u_group[groupid] = iommu_group_ref_get(group);
 	} else {
 		iommu_group_ref_get(group);
 	}
@@ -1470,6 +1471,9 @@ static void mtk_iommu_remove(struct platform_device *pdev)
 	iommu_device_sysfs_remove(&data->iommu);
 	iommu_device_unregister(&data->iommu);
 
+	for (i = 0; i < MTK_IOMMU_GROUP_MAX; i++)
+		iommu_group_put(data->m4u_group[i]);
+
 	list_del(&data->list);
 
 	if (MTK_IOMMU_IS_TYPE(data->plat_data, MTK_IOMMU_TYPE_MM)) {

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-iommu-mediatek-group-ref-326d67737aa2

Best regards,
--  
Matt Cabrices <mattcabrices@gmail.com>



