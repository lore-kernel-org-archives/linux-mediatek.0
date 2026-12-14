Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B7606DEF8
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E1KBv70b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=napr3eWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tiL1s6nAHOtpq/Tl67DR/sQyruPWhjZmbA0SPz68SG4=; b=E1KBv70bYWPFqfiMDUh/IOqHqX
	WRO9V1QlrUy/0GtBH+fEoWT2xajNbPKdAoideOtjzv1JnQFvuabdGc559qrm+ZzS7LPDQIrA6188w
	8Pz+6ZJ3CAC8MY1XAEl/DAuOa4fpiKFBslSdzmu8UdVPsfoX0doLeZNDUNa7aSMO7sUnLKaG20kdT
	nLp4FhToQbEmJjasUnYzQHAf19dawA2wHgINqHWQWaVINg7MxW3clnYoQNpaTtixsBo870RQrpFjZ
	Va/nUshy6CINrNPLJMVwCHW6ab/pfhES0xEsFeMSVyB685bQSY5+HTld+59Lknzy0lyQnzHz5CrXN
	2R2XOkzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23L-00000006pmN-2TS6;
	Mon, 14 Dec 2026 09:09:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22R-00000006o3N-2sCk;
	Mon, 14 Dec 2026 09:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E8D27452A3;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2870B1F02828;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=tiL1s6nAHOtpq/Tl67DR/sQyruPWhjZmbA0SPz68SG4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=napr3eWk8gAaDWBwIDnUphGir/ghqX84/7JzFvA99mr8uP1twBjuTaHViQAluk+2y
	 E0L5A+czr3p47bWDvsbbfnkJaL35al3FSOFiacqgTs1jomcTsa6kU0g6AGtteZmiG0
	 EYc9/92g1sIEKRlDZRxbziU+rathCua6VPTFcPXHR4IDqecFo4nT9POvbQKYos80R2
	 B2lfrIcn0ZVrcTzna3NQch+gqwzmyArTn7jyWQwGr0/suVmRAkbFBJ2yV8ocTbo8Hm
	 r/xjyyy42q6pqKlW0jp+H2I31fFu9VNWhSDUdrMsPEz3c15R6CMRjs3dUUTvgRI5H+
	 5zej/TP6RNS2g==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: sre@kernel.org, linux-kernel@vger.kernel.org, 
	andy.shevchenko@gmail.com, linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
	matthias.bgg@gmail.com, linux-mediatek@lists.infradead.org, 
	angelogioacchino.delregno@collabora.com, stable@vger.kernel.org, chiaen_wu@richtek.com
Subject: Re: [PATCH] power: supply: mt6370-charger: Init attach_lock before
 registering psy
Message-ID: <20261214-russet-oriole-from-saturn-64ced2@quoll>
References: <20261212074113.3138834-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212074113.3138834-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 15:41:12 +0800, Yuanfu Xie wrote:
> mt6370_chg_probe() calls mt6370_chg_init_psy(), which registers the
> power supply device, before devm_mutex_init() initializes
> priv->attach_lock. Once devm_power_supply_register() returns, the psy
> device is visible in /sys/class/power_supply/ and psy->use_cnt > 0, so
> a read of the "online" attribute reaches mt6370_chg_get_online(), which
> executes mutex_lock(&priv->attach_lock) on a mutex that is still all
> zeroes from the devm_kzalloc_obj() allocation. With CONFIG_DEBUG_MUTEXES
> this triggers DEBUG_LOCKS_WARN_ON(lock->magic != lock) in
> __mutex_lock(). On a kernel without the debug options the read is
> silently unlocked, and a write to "online" (root-writable) in the same
> window calls queue_work(priv->wq, ...) while priv->wq is still NULL.
> 
> The warning below is from a Linux 7.4.0-rc6 QEMU guest with
> CONFIG_DEBUG_MUTEXES=y, CONFIG_PROVE_LOCKING=y and KASAN, with the
> driver built unchanged as a module and the device created by a stub
> platform device; a helper module held the window open for 1 s by
> pausing the return of devm_power_supply_register() while an
> unprivileged read of the "online" attribute landed inside it:
> 
>  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa5d/0x1510, CPU#1: cat/87
>  Call Trace:
>   <TASK>
>   mt6370_chg_get_property+0xbc/0x500 [mt6370_charger]
>   ? __power_supply_get_property.part.0+0x87/0x260
>   power_supply_get_property+0x78/0xc0
>   power_supply_format_property+0x165/0x570
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   </TASK>
> 
> Move the psy registration after the attach_lock, workqueue and delayed
> work initialization so that the lock and the workqueue are ready before
> the device becomes visible. Registering the psy last would also make
> devres unregister it first on the failure and unbind paths, while
> devm_work_autocancel() cancels bc12_work later, and bc12_work calls
> power_supply_changed(priv->psy). Add a devm action after the psy
> registration that cancels bc12_work, so the work is quiesced before the
> psy is unregistered. The moved block only depends on priv, and on the
> failure exits between the old and the new position the psy has not been
> registered yet, so no other error path changes.
> 
> Fixes: 233cb8a47d65 ("power: supply: mt6370: Add MediaTek MT6370 charger driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/power/supply/mt6370-charger.c | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
> 
> Tested on a Linux 7.4-rc6 kernel with CONFIG_DEBUG_MUTEXES=y,
> CONFIG_PROVE_LOCKING=y and KASAN, with the driver built unchanged as a
> module and the device created by a stub platform device. Reading the
> "online" attribute inside the window after devm_power_supply_register()
> returned produced the warning shown above in 4/4 runs without this
> patch; with this patch applied, the same run produced no warning 1/1.
> These runs used a kprobe_widen helper module to hold the window open
> for 1 s; the natural window is the few instructions between
> devm_power_supply_register() returning and devm_mutex_init(), and the
> unwidened case was not demonstrated. On torvalds/master this patch was
> only applied with git am and checked with checkpatch.pl --strict.
> 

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





