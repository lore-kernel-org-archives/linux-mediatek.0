Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EC560884D3
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O4285kJ/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEkz4l/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1VPypzF7Wd0LuCO4YapY3Tx0FeHVoJAEoPpL94gNH1Y=; b=O4285kJ/rSZhm7Cx/euijEMNyb
	+k6OU2zgsdso43thSp0hefc56S5mxtpkz/CSKn0teqGgxJzSYhhR4lDHwkHzNQFV9EUqM7X0JrQZl
	dWqZvHJLwFuvC8v/U/1hkvtlNifnZ1cuHpBk+8GEclj3R3qLZQhtxAHCVAmVosv1givv9kFfG6GHQ
	vXoaDVY9NelQVhFipMHKcWJd5JC+Sdbu0xA46yVSGzSUq4QI5W0IP9MrXpqCXIq8TnHRWG4jyKGvr
	a6u+pqSzOg7S1iyaovi4NLKMGyjeg/4mD6eVGZ6SnBX/ETBg82qIYLtihft0wqDT0hlr+MymfMYve
	Ul8eHE9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22u-00000006p1t-312w;
	Mon, 14 Dec 2026 09:08:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22P-00000006o0r-3hnJ;
	Mon, 14 Dec 2026 09:08:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39B3C40756;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6494F1F02824;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=1VPypzF7Wd0LuCO4YapY3Tx0FeHVoJAEoPpL94gNH1Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AEkz4l/yppWfetrcI+09K2beLrUdu2gYmSk7o9FJcy+pjtsFe9/GRO5laTqjV8dGa
	 qnWTfM9WhskE/yufP3WXqUNiNldLV+gPyqgPBNlpcp3WUzm8Sg2Prh2Sp/6MWKzVPV
	 Iw8Zg3A5K+M5MyWMFatTcH05LixZsKV+YbB5N87dJZyx2JxGrrFw2i+YMx0u8ZgxeY
	 KTUwZRgJr+wAqTQ7//o6XadJwtCLRYZPm4siFutHxUvht3a87LFeH6oOQCxNL1brJs
	 Ea6P+O6zInYNei0CTzoDV/ff7bNZ1KsRrkd+/VNlkf4QFchxKiIRcN+skoROscB0K5
	 BVUAcqc4OTcUw==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Tiffany Lin <tiffany.lin@mediatek.com>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, linux-kernel@vger.kernel.org, 
	Yunfei Dong <yunfei.dong@mediatek.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH] media: mtk-vcodec-enc: unregister device before m2m_dev
 release
Message-ID: <20261214-liberal-muskox-of-stamina-84c1a8@quoll>
References: <20261212093104.2754350-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212093104.2754350-1-haojiang@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 17:31:04 +0800, Hao Jiang wrote:
> mtk_vcodec_enc_remove() calls v4l2_m2m_release() on dev->m2m_dev_enc
> before video_unregister_device().  v4l2_m2m_release() frees the struct
> v4l2_m2m_dev that v4l2_m2m_init() allocated in mtk_vcodec_probe(), while
> the video device is still registered, so v4l2_open() still accepts opens
> until the later call returns.  A userspace open() that lands in this
> window reaches fops_vcodec_open(), which passes the already freed
> dev->m2m_dev_enc to v4l2_m2m_ctx_init() and stores it in the new context.
> The following close() calls fops_vcodec_release(), v4l2_m2m_ctx_release()
> and then v4l2_m2m_cancel_job(), which takes &m2m_dev->job_spinlock on the
> freed object.
> 
> A KASAN report from a debug kernel is included below.  The object is the
> kmalloc-1k allocation from v4l2_m2m_init(), freed by
> mtk_vcodec_enc_remove(), and read again from the release path.
> 
> Unregister the video device before releasing the m2m device, so that the
> window no longer exposes an openable device.  Moving
> video_unregister_device() to the top of mtk_vcodec_enc_remove() is safe:
> at that point dev->vfd_enc, dev->m2m_dev_enc and dev->encode_workqueue
> are all still valid, video_unregister_device() itself does not touch the
> m2m device or the workqueue, and v4l2_m2m_release() is still called once
> by mtk_vcodec_enc_remove().  The probe error path needs no change because
> it only runs when video_register_device() failed and the node was never
> published.  This change only closes the open-in-window path; it does not
> extend the lifetime of m2m_dev past removal for descriptors that were
> already open before the unbind, which are released after
> mtk_vcodec_enc_remove() returns and are outside the scope of this patch.
> 
> Fixes: 4e855a6efa54 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Encoder Driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
> CONFIG_DEBUG_SHIRQ=y, CONFIG_LOCKDEP=y, CONFIG_DEBUG_OBJECTS=y and
> CONFIG_PROVE_LOCKING=y, using a stub platform device that provides the
> SCP/rproc, clock, MMIO and IRQ resources mtk_vcodec_probe() needs.
> Without the patch, opening and closing the still registered video device
> inside the remove window produces the KASAN report below 3/3 times; with
> the patch, the same in-window open fails (24/24 attempts) and no report
> appears 2/2 times.
> A reproducer is available privately on request.
> 
> [   11.179225] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   11.179246] Read of size 1 at addr ffff88800c1f4230 by task sh/105
> [   11.179592]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
> [   11.179734]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
> [   11.179779]  fops_vcodec_release+0x75/0x160 [mtk_vcodec_enc]
> [   11.179815]  v4l2_release+0x12b/0x1a0
> [   11.179831]  __fput+0x1f1/0x4b0
> [   11.180238]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   11.180268]  mtk_vcodec_probe+0x469/0x710 [mtk_vcodec_enc]
> [   11.180509]  kfree+0x31f/0x500
> [   11.180518]  mtk_vcodec_enc_remove+0x50/0xc0 [mtk_vcodec_enc]
> [   11.180603]  which belongs to the cache kmalloc-1k of size 1024
> [   11.180610]  The buggy address is located 560 bytes inside of
> [   11.180610]  freed 1024-byte region [ffff88800c1f4000, ffff88800c1f4400)
> 
>  drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





