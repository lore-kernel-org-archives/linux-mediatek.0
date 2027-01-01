Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3110606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 17:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i8apLOq3;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VeEogsPX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/Htp2KieJ6/cgAX682/ab3lBfaST2beGNSQVIctYNZI=; b=i8apLOq3JXyybM8xGR2UovySA3
	f9Yi5R8fG8/8S2r5PjjdSz9cKfrQPGK5Mq2XmKO42n+KUesA2J8Lom2wDs3OdS2dCCTYcsz+1x4OX
	c5MXkpMYu4/qjBMC2aD8+742obUp/CBPZNdS9nu80BLyVOTjOdvS+e56mJsQpXWiDEKhgUGXj8QE+
	YsKqD9tT4UrQlLmaJjHDrKn0gt3roplwxY7ZbBZ7Uxoubz9M9k7NuoCm6fxL7ubqy/MV1wuhLm2M8
	8IOMobTkl8sHs7u2m4PTGE8z+nAnJfFO+XFD/O783+wO40JrJuEWqfG67/SEatll/CZ3Mz0OwnZ1B
	xceoLTew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgHK-00000001i9t-1kkT;
	Fri, 01 Jan 2027 17:18:58 +0000
Received: from azure-sdnproxy.icoremail.net ([52.187.6.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgHG-00000001i9K-2PyI;
	Fri, 01 Jan 2027 17:18:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=/Htp2KieJ6/cgAX682/ab3lBfaST2beGNS
	QVIctYNZI=; b=VeEogsPXbQwniURyOxHk01AJaMHQ/McNRUZtDmAhNQneodgilb
	Cpmi3v3bHrvaS1VIrkxishoxKEcUklwTDCZwLZIWzA/arbtOAQik07fCJFMZ3xBr
	RDA/tRJ0pdb8Rs7fVxcRM6inZdOi8/uAA8ZnKjJliuKPTh6sWZlH/rTY8=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQBnNjr23zdr3NlTAA--.56350S2;
	Sat, 02 Jan 2027 01:18:46 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sujuan Chen <sujuan.chen@mediatek.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@kernel.org>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] net: ethernet: mtk_wed: AB-BA deadlock between rtnl_mutex and hw_lock
Date: Sat,  2 Jan 2027 01:18:41 +0800
Message-ID: <20270101171841.14544-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ywQGZQBnNjr23zdr3NlTAA--.56350S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWr17ZrW3JFW7ZFyxZr1fZwb_yoW5ZF1DpF
	1fur47GFyUWrykXr4Uuw48ZFyUWw4Ygr47Wrn5Cr1rCFy5ZF4FvrW0q3WfZayxKrZrG3s0
	qF17X3ykWa1jyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67AK6r
	4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUYpxRPUUUUU=
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgETCWs21LCXGAAAsv
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_091854_788042_F9D0B8CB 
X-CRM114-Status: UNSURE (   6.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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

A static concurrency/deadlock analysis tool flagged an AB-BA lock-order
inversion between rtnl_mutex and WED hw_lock in
drivers/net/ethernet/mediatek/mtk_wed.c and mtk_eth_soc.c (inspected on
mainline commit ec4bfec84a86), which we confirmed by manual inspection
and reproduced in QEMU.

Note on Prior Discussion
------------------------
An automated review of patch 5/8 in Gleb Pesin's v3 mtk_eth_soc
cleanup series identified this pre-existing lock inversion.
  https://lore.kernel.org/r/179825201336.179043.13233003784945196985@kernel.org
Gleb split two fixes out of that series on Dec 30. Patch 1/2 handles
clock cleanup on reset failure. Patch 2/2 drains reset work on
teardown. Neither changes the RTNL and hw_lock ordering.
  https://lore.kernel.org/r/20261230-mtk-eth-reset-fixes-v1-1-6c2f84c7ce3a@gmail.com
  https://lore.kernel.org/r/20261230-mtk-eth-reset-fixes-v1-2-6c2f84c7ce3a@gmail.com

Because fixing this spans Ethernet (mtk_eth_soc/mtk_wed) and WLAN
(mt76) callbacks as well as multi-WED DMA device selection, we are
reporting the full evidence here to coordinate across both sides.

Root Cause & Locking Cycle
--------------------------
Since commits 804775dfc288 ("net: ethernet: mtk_eth_soc: add support for
Wireless Ethernet Dispatch (WED)") and 08a764a7c51b ("net: ethernet:
mtk_wed: add reset/reset_complete callbacks"):

- mtk_pending_work() acquires rtnl_lock() and calls mtk_wed_fe_reset()
  and mtk_wed_fe_reset_complete(), both of which acquire hw_lock
  (rtnl_mutex -> hw_lock). In addition, mtk_wed_fe_reset() invokes
  dev->wlan.reset(dev) while holding hw_lock, and WLAN handlers such as
  mt7915_mmio_wed_reset() drop and re-acquire rtnl_lock().
- Conversely, mtk_wed_attach() and mtk_wed_detach() acquire hw_lock and
  call mtk_eth_set_dma_device(), which acquires rtnl_lock()
  (hw_lock -> rtnl_mutex):

  mtk_pending_work() [holds rtnl_mutex]
    -> mtk_wed_fe_reset()
      -> mutex_lock(&hw_lock) [blocks]

  mtk_wed_attach() / mtk_wed_detach() [holds hw_lock]
    -> mtk_eth_set_dma_device()
      -> rtnl_lock() [blocks]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module populated hw_list[0] with a dummy eth/WED device,
added a 180 ms delay at mtk_eth_set_dma_device() during
mtk_wed_attach(), and called mtk_wed_fe_reset() under rtnl_lock().
Lockdep reported the circular locking dependency between rtnl_mutex and
hw_lock, and both tasks blocked across our 4.5s watchdog window.

The test covered attach and front-end reset. We examined detach and
the WLAN callbacks by inspection. We did not run kernel selftests or
test on physical MediaTek Ethernet or mt76 WED hardware.

Design Question
---------------
How would the maintainers prefer to enforce a consistent rtnl_mutex ->
hw_lock ordering across mtk_eth_set_dma_device() (including multi-WED
DMA device selection), dev->wlan.reset(dev) callbacks, and
mtk_wed_detach() / mtk_wed_exit() synchronization?

Best regards,
Pei Wang


