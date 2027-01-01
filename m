Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CA9606A698
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 15:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyi6qMRS;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=R4/m/63X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QZVCQleNV8ohMN+oXVuZxLLXqrm74swjXE/NvnE9sdY=; b=kyi6qMRSy7SaAAVEwjcBxOGVLJ
	WY2r8FvLY/s01nuDzHItb3i95ZX7MWdMWYaakkAafzacJSXTCcc6YZCm9nRsKQFqal+HiImaE76FQ
	4haINK46RjRML6sMBYNTuFP6hL3faptNlRjnYb2lze4pi1zAFyYEJ0HkI7LpToS1PoJdD6fsnbMbw
	8RGvaQV1dtxLg4GqDZ7jSz9PiK2KwYVcjILrGABhLHGBN6hqmBYZLzLPCLrH7+p+qdSPTiBBVjgc8
	qao+By5UUC8+poi+StzDJ5zT2spT8DEGx6rkWyIGeaRxnI3ds1yKDEi9Yi6TT1nNePmokJQKiehyI
	mgDO7/5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjes7-00000001dER-1GjF;
	Fri, 01 Jan 2027 15:48:51 +0000
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net ([206.189.79.184])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjes4-00000001dDX-0ozc;
	Fri, 01 Jan 2027 15:48:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=QZVCQleNV8ohMN+oXVuZxLLXqrm74swjXE
	/NvnE9sdY=; b=R4/m/63XuGaCxDvlrh1tpMp9X17HJ7qtz/m31sPQEHLQ+qchdH
	VL8i3sJN+P0Ba5JwcAoL1NFAcbfuBnuMK4Nox0RGmA3upk63RWP92e9FDalx/fRu
	t5sGB8KlukV78iCcirtRE9oGIIlzANSmdmN9W2/No7erQ2ho+lvSD+VPg=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQDHIbfbyjdrNj41AA--.14318S2;
	Fri, 01 Jan 2027 23:48:44 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jacobs Wu <jacobs.wu@mediatek.com>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] wifi: mt76: mt7925: wiphy_lock deadlock between ieee80211_stop_device() and mt7925_nan_deferred_work()
Date: Fri,  1 Jan 2027 23:48:43 +0800
Message-ID: <20270101154843.6246-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yQQGZQDHIbfbyjdrNj41AA--.14318S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJrW5Cw4rKw4UGrWDtw4xWFg_yoW8Kr13pF
	Waq3y7K3yUGw1UZrWUJr4UXFWUuw4UGF43Ar18Wr1fC3WayF1xXw1jkFyfta45CrZ7A3yx
	uFWkJ3s5ArWj9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5Ww
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUk0D7DUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQABsw
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_074848_257067_3F96FBFE 
X-CRM114-Status: UNSURE (   3.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA deadlock in
drivers/net/wireless/mediatek/mt76/mt7925/ (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
QEMU. Because fixing all cancellation points touches shared mt792x code
as well as both PCI and USB teardown paths that we cannot exercise on
real hardware, we are reporting the issue first for your feedback.

Root Cause & Locking Cycle
--------------------------
Since commit 86bd20cb500a ("wifi: mt76: mt7925: support deferred NAN
schedule update and cluster events"), mt7925 queues
dev->nan_deferred_work onto mac80211's local->workqueue via
ieee80211_queue_work(), and mt7925_nan_deferred_work() acquires
wiphy_lock(dev->mt76.hw->wiphy).

However, mac80211 flushes local->workqueue while already holding
wiphy_lock() in ieee80211_stop_device() and __ieee80211_suspend():

  ieee80211_stop_device() / __ieee80211_suspend() [holds wiphy->mtx]
    -> flush_workqueue(local->workqueue) [waits for nan_deferred_work]

  mt7925_nan_deferred_work() [on local->workqueue]
    -> wiphy_lock(dev->mt76.hw->wiphy) [blocks on wiphy->mtx]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module raced ieee80211_stop_device() against
mt7925_nan_deferred_work() queued on local->workqueue. Lockdep reported
the circular locking dependency between wiphy->mtx and local->workqueue,
and both tasks blocked across our 4.5s watchdog window. No physical
MediaTek MT7925 PCI or USB hardware was tested.

Design Question
---------------
Converting dev->nan_deferred_work from struct work_struct to struct
wiphy_work (like dev->reset_vif_work) would keep the NAN work off
local->workqueue. mac80211 would still flush that queue under
wiphy_lock(), but the flush would no longer wait for the NAN work.
Could the maintainers advise which layers should own wiphy_work_cancel()
and pending-flag clearing across mt7925_stop_nan(),
mt7925_remove_interface(), mt7925_stop()/mt7925u_stop(), PCI
unregister, and shared mt792x USB disconnect?

Best regards,
Pei Wang


