Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38716606A32E
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 08:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQ3iJ/oS;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=WjJPFYCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wc/bda8Zb5UBkFy5JiJ0WkvqyDZLyd7OeCckGAG68xY=; b=PQ3iJ/oS6alP2ArjTKE9G43GbL
	Hnh1eCaqId20TqdpjACgAqROXiexvTZrP/nVRvzfMITSvwJYHwqoI37JxopwlRHZWvGqCEYnWPryH
	++OC2YhZJJjDdJ6pI8h6gj3enIjnfLDDTCnZtEFFEncESkxz+mAQJcVDP6Rz9A3cP0A76ZuGxICiq
	QJ93rgM3Gbi3StIyiBtK4PJz5Z6RdOIlz7SQ5pdakAEw4WNSsb7Es38rwIuGADtsw4JA3TjmjtFBB
	BjK+y4BpgalPB4icypJI+89K7tOLnNIqrOB5l4KTrMJsIsyzwzOoLRDeygBEniaMVyqbKYcwe7VHN
	+PxHIJ8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcI2t-00000002f5N-2qhm;
	Sat, 12 Dec 2026 08:01:31 +0000
Received: from out203-205-221-239.mail.qq.com ([203.205.221.239])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcI2p-00000002f4T-40Qz
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 08:01:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797062478;
	bh=wc/bda8Zb5UBkFy5JiJ0WkvqyDZLyd7OeCckGAG68xY=;
	h=From:To:Cc:Subject:Date;
	b=WjJPFYCV+Wgz3RTexlYeKuQ3dS0QEB4nfLpyDYfbbr7r1eyrhd0ZinjtrsUY2fKWU
	 go0oQtImpEwYkZO0EBXTYdNwmHYwj4n1v/10ZHlLTyGYzVWm/BLnq4N9FM96GnRF1w
	 K9HR/Vw8mKYi2qeIWTB/20L2rBb3v1JBW2U6A8Z0=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 4F2E6A5; Sat, 12 Dec 2026 16:01:15 +0800
X-QQ-mid: xmsmtpt1797062475trg97qe6x
Message-ID: <tencent_DFF68241E854891A603FF240C4E1FD10400A@qq.com>
X-QQ-XMAILINFO: NMiAo2azIaDAGh9q0FIMml/vFlzJyDJAQkUTxMIDL/xG9r3ktvRlnTO6b2J1yn
	 Qa7NChGFRVZ/B73kzIyOk+tLrnzCUZKm5t3lJ54B4jNHgl1tVopljizfU4BmilXWZ2ZXCpdlQU35
	 ATN6Ugdy/YCDhMFu9ETsTZaVodw3QZT2crXJchSTabXBJ6r4vqSkXCfX8f+nQHr9tMi3UFmvHvce
	 Z1ZNcvXYApPBc0z1mCVO557adFV8DU1d0u3ozAXmAeyXMXPGv8vueIyII3Tg1DeIMubhjXfkTvVL
	 azUspw7cR0i0a96pa6TzfIs2LDZjHkvOiLjnJcSp59YBV1dXUBTS0EC/rWUQNkm7kRItiDHhMaQe
	 dz0OdUTK4KyVoZYWNIODeNWiwFulufaqvv7wBVPCNMW/rUxaPcMi+t8LW/YnXOJW3QcspRqYDI4H
	 wAguM+v+m8HvbViXToilFB5fzIFu0u0s7Fp2r7IfnxAgP9pySPdc5Z5W8cf08eZCecknYafV+ziu
	 p/Wmm7GgOrhc7H55oeeqCvK54z4P5pHUyN03wr1Tn86B1qhgIZja6Lpg348fkJo/jajVdrPMP65C
	 Du1zzlM4S96SVzcQqJq6bNEsHhQg7cppG4lM58zkd6rOujqu0ZkDMmRA2s2WkNTfuuGy7qPJhMeg
	 kxP1Bcff4VQNu++3k4gbUvdJ/KvoRoNuqggjslpvdbjARW/buDC5gzG42I4AkAOO5IZSM60LX4ym
	 7CRhvOMWBOfqxLqAKXhwf7B35RYCZVnhQq6rAiLNuvOpKg18h7fDHNSE3TtOa8N2/k0rLgjJ9IiF
	 mDqNtGxcGc+1yGOjICiQJz3Y9X8sD8/5Fjvun30kSzwbZZCY3wUqb2uNm7sUeABuuA6PsKc2bSOQ
	 3YJ07GcqxfsVE+6h2satToCg1LorOh0KmFAI6K9m9oioJPzzAgbMfPTJny2FYiWHoj5mBHr5AhHl
	 ykHtp0yRGmktDlxnoOfQlHx4BTtQ/cHKwoglIJ5R0BHps7zQREaT7KmptHanqs2MIKvUC0j/a1gf
	 IZhM//jVWSomt1EE4MXBkMlYyvDtA3IsitFclUnrxNILfNAzNbkK2TEFP3LQsGBdo2QuxdUmLlgN
	 MzRyXC
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Sen Chu <sen.chu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-leds@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] leds: mt6323: Fix premature mutex destruction
Date: Sat, 12 Dec 2026 08:01:13 +0000
X-OQ-MSGID: <20261212080114.821648-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_000128_344398_5E681DEB 
X-CRM114-Status: GOOD (  11.33  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt6323_led_remove() destroys leds->lock before devres unregisters the
LED class devices. During unregistration, led_classdev_unregister()
can queue a brightness update to turn off the LED. The worker calls
mt6323_led_set_brightness(), which tries to acquire the destroyed
mutex and triggers a warning when CONFIG_DEBUG_MUTEXES is enabled.

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock
  Workqueue: leds set_brightness_delayed
  Call Trace:
   mutex_lock_nested
   mt6323_led_set_brightness
   set_brightness_delayed_set_brightness
   set_brightness_delayed
   process_one_work
   worker_thread

Use devm_mutex_init() before registering the LED class devices so
that the mutex remains valid until all LEDs have been unregistered
and their pending brightness work has been flushed. This also ensures
proper cleanup on probe failure.

Fixes: 216ec6cc4c19 ("leds: Add LED support for MT6323 PMIC")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux v7.4-rc6 (292ac9b693fa) in QEMU with a simulated MT6323
device, CONFIG_DEBUG_MUTEXES=y and CONFIG_DEBUG_TEST_DRIVER_REMOVE=y.
The original driver warned during automatic removal after the first
probe in all three runs. With the fix, the automatic remove/reprobe
cycle and a subsequent manual unbind completed without warnings.

 drivers/leds/leds-mt6323.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/leds-mt6323.c b/drivers/leds/leds-mt6323.c
index bac5c40985a2..f58938068fdc 100644
--- a/drivers/leds/leds-mt6323.c
+++ b/drivers/leds/leds-mt6323.c
@@ -553,7 +553,9 @@ static int mt6323_led_probe(struct platform_device *pdev)
 	 * controlled.
 	 */
 	leds->hw = hw;
-	mutex_init(&leds->lock);
+	ret = devm_mutex_init(dev, &leds->lock);
+	if (ret)
+		return ret;
 
 	status = RG_DRV_32K_CK_PDN;
 	ret = regmap_update_bits(leds->hw->regmap, regs->top_ckpdn[0],
@@ -637,8 +639,6 @@ static void mt6323_led_remove(struct platform_device *pdev)
 	regmap_update_bits(leds->hw->regmap, regs->top_ckpdn[0],
 			   RG_DRV_32K_CK_PDN_MASK,
 			   RG_DRV_32K_CK_PDN);
-
-	mutex_destroy(&leds->lock);
 }
 
 static const struct mt6323_regs mt6323_registers = {


