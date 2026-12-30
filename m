Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1502606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 22:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L5FS1F0O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHXohPdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mRstzFcsnM/lLPImjT6k1w8eWDzj5Oq46EOo9aYF3TE=; b=L5FS1F0Odq11FkE5n6y2h5sQVq
	15q/rwyWYQQwQVbQmjXPhy7znM1wVocB2KSb7Ugthxxo64pifPOt5b7acWoinwMWU3Cs1kSMFTnjQ
	Bojx1xyfKzpZgFswlJa8hJvY5g9Phk8qYM//9tM49SnfsgxAHOyuOSyk7f2qDLSUjk7f/0eQ320hK
	s5cMZocloNoQ9yfdJVrBQVr/iTU87krece1isOOSrNCWHTTznftYeyntePH+uvMos/apmYVh1yMcM
	+UMYNqB/kKwtq4+CcyI9c7p/7lX9xBKDsFN5RWRf2RY3oik1Yc80/lp6eKThdzcbLxKwO9QZakn/L
	hdct8Shg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1kP-00000006Rhq-2gOD;
	Wed, 30 Dec 2026 22:02:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1kO-00000006Rhf-2XK8
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 22:02:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D1BC4411C;
	Wed, 30 Dec 2026 22:02:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798668136;
	b=TSTOxJSxu08xg16yUZKQhTALYEtvhS4s8WgSnL9jn57qRNVki46RvA0IvvpTYC1nN9+V
	 Id3Mln7AomRVCC4YMlcEn2LfcS3/pnOm3M+PwDNvlao/HVXszRh/O6NOWc8RLXU3PnTwI
	 ZXAs73p5kORaChy8IK2dVUrLf3G2fn2G7kUvQaBFrn3UPNt2fy5aD1CHH83jFQ02bShmo
	 Qf3km2zrJdj2Hn7SbkPkdiyHgcPzMTJSQOhJELHS48TWAxeJFPf4Jre1RNbZvIcJqwMoe
	 C6vb1E+JOVSz8HvR9aJZmHRLGa4TfDxLshCXMQAEVWvd4EJBonj/6G7tAuSylWAsZ+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798668136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mRstzFcsnM/lLPImjT6k1w8eWDzj5Oq46EOo9aYF3TE=;
	b=zjESYGZrqpk9ZMJg7g+N6OqVdx26jK6o7wqwmosR0a+iFquOW9wIwUf1tBGNA70UFVM+
	 ONQZB8g1AWyT96VfHs58WaxKXLcpkGsXaE6HEIIIn0rVObhCoE+BzrSjQttYPUf8qQ/Dk
	 /YSP+hjVOxa0EqzRooTgYEqoiuBTP8LC1sOEh/ndfb5AqHp3oq0nOtm1iEODhABj2sH9X
	 JkJHTiSHhUp9cwNwSJWRpZhxA7Y2f1S6IXnuQ0ceHvBl8pEQ99Q5ZfJrPn+fTq2e7EloZ
	 Gut1Pn0xzSVXyWaBai+cCdA5oFx/iAvhsil7Valj1LiKV/qzFanYMwZiIzvAfZbCTrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 653ED1F000DC;
	Wed, 30 Dec 2026 22:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798668135;
	bh=mRstzFcsnM/lLPImjT6k1w8eWDzj5Oq46EOo9aYF3TE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LHXohPdFBzxHFwNBOe0a62uJTwsPQMhq+FcaZpgQ4cBu/dG7ZqcM9W8TqzLdksvLe
	 rhMk7EKF47NYylbMMLPwB2sm6vvPcbwd6/huWFSlf1xkzAZTqW6eQZWwtO/cerewJg
	 UuRNUMj2pp7zH1ryvGk12biGj9+lIyXWAvlLzzbJB8McCCLZR6xl3+ACOdyCYnyB7W
	 oQa9RUAgpobxjOEawIaY11UH5Skxm3R7Bzs4qrzAfE9WscagGYdyEabAuV0JhW/ERu
	 dkyLvxJPoZYYIf2W/Jb3ClpYVX7jCJ8eSqQRvqgJ0okWOdqZAZJM3HaMlKMsIn+C6X
	 pcXVC96rXdfaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E89C058C7F;
	Wed, 30 Dec 2026 22:02:14 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 23:02:14 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: free the firmware log buffer on
 unload
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mt7915-fwlog-leak-v1-1-6bd2a1e50ed4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2ol0jGD9FeNiWqZQxWJafCSEf
 7fF5Tk59y6QJHpJcK4WiPL2yU8hg9pVYAcOvaDvMgPV1Cg61PiYW62O6D7j1OMofEfXmpNmcqR
 JQ949ozj/3T4vkPMGrn+bXuYmdi53pTOcBE3kYIeigun2W72uP+4RDG+WAAAA
X-Change-ID: 20261230-mt7915-fwlog-leak-f7b89a2f2929
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798668134; l=4453;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=SGKAyyxOn3+gtrgVJEa/TdQeDkmw7m8fRN3TEMDQJdA=;
 b=961MsreQUbR2JjJA5G5qVXrLi60p1nUlElyZ71yX7iM45ANYlnwHeH8wf2h5/AcEupjYRU0Tk
 yETVHQEHcXGCxAJuopAaUDI85IStB/3sYbHR2AVpxmxt85EPYFY50+f
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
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
Reply-To: achterin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Krapp <achterin@gmail.com>

Writing to fw_debug_bin in debugfs opens a relay channel for the firmware
log, but nothing closes it. If the log was used, every unload of the driver
leaks its buffer of about 750 KiB.

Close the channel after the hw is unregistered and rx is stopped. Before
that, another write to fw_debug_bin could open a new channel, and the
firmware could still send log messages.

At this point, fwlog_data is already removed together with the debugfs
directory of the hw. Do not remove it again in remove_buf_file_cb(). The
callback itself has to stay, because relay_open() fails without it.

Fixes: 988845c9361a ("mt76: mt7915: add support for passing chip/firmware debug data to user space")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the leak, write the fix and run the test
below on my router. I reviewed the patch and the results.

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there.

I loaded and unloaded the driver three times and then counted the relay
buffers that were left in /proc/vmallocinfo:

                          without the fix    with the fix
  log not used            0                  0
  log used                3                  0

With the fix, I also unloaded the driver three times while the firmware
was sending log messages and fwlog_data was being read. The buffer was
freed when the reader closed the file, without kernel warnings.

mt7996 has the same code. I left it unchanged because I have not tested it.
---
 drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c | 12 ++++++++++--
 drivers/net/wireless/mediatek/mt76/mt7915/init.c    |  1 +
 drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h  |  1 +
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
index 05207f63f94c..5b8b74efecd2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
@@ -567,8 +567,9 @@ create_buf_file_cb(const char *filename, struct dentry *parent, umode_t mode,
 static int
 remove_buf_file_cb(struct dentry *f)
 {
-	debugfs_remove(f);
-
+	/* relay requires this callback, but the file is already removed
+	 * together with the debugfs directory of the hw
+	 */
 	return 0;
 }
 
@@ -1310,6 +1311,13 @@ mt7915_debugfs_write_fwlog(struct mt7915_dev *dev, const void *hdr, int hdrlen,
 	spin_unlock_irqrestore(&lock, flags);
 }
 
+/* call after the hw is unregistered and rx is stopped */
+void mt7915_debugfs_close_fwlog(struct mt7915_dev *dev)
+{
+	relay_close(dev->relay_fwlog);
+	dev->relay_fwlog = NULL;
+}
+
 void mt7915_debugfs_rx_fw_monitor(struct mt7915_dev *dev, const void *data, int len)
 {
 	struct {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/init.c b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
index 4b3bf2648d3d..19e8c8515848 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
@@ -1375,6 +1375,7 @@ void mt7915_unregister_device(struct mt7915_dev *dev)
 	mt7915_unregister_thermal(&dev->phy);
 	mt76_unregister_device(&dev->mt76);
 	mt7915_stop_hardware(dev);
+	mt7915_debugfs_close_fwlog(dev);
 
 	mt76_free_device(&dev->mt76);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h b/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
index e8d4c8ba4692..15750846ad9a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
@@ -640,6 +640,7 @@ int mt7915_mcu_muru_debug_set(struct mt7915_dev *dev, bool enable);
 int mt7915_mcu_muru_debug_get(struct mt7915_phy *phy);
 int mt7915_mcu_wed_enable_rx_stats(struct mt7915_dev *dev);
 int mt7915_init_debugfs(struct mt7915_phy *phy);
+void mt7915_debugfs_close_fwlog(struct mt7915_dev *dev);
 void mt7915_debugfs_rx_fw_monitor(struct mt7915_dev *dev, const void *data, int len);
 bool mt7915_debugfs_rx_log(struct mt7915_dev *dev, const void *data, int len);
 #ifdef CONFIG_MAC80211_DEBUGFS

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-fwlog-leak-f7b89a2f2929

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



