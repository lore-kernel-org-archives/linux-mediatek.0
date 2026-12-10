Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52221606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eldriUlY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sblGyeM4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=; b=eldriUlYpzf0tE
	+FxwK3q7yDE/bjgIeTwRpSR+YNPNQZUyx0VItU1fuH26RhnJMpqrPKPDa770tWm0IkLoFTbqIo593
	XnpxQwKwlnkckO1wRybo16TedrcQ3OLy3UzlJtgaI++JugdKxPQwQAWXpXZ8NitykFgKmROL8dtVy
	iUgmbCrtsjGJT2bkuy9XSUBletH6tQfCA8QQaz7+PMVyxyyfjq6nDsCtA8xc2wiAY1rlIXGZ87Sro
	YycTsQMpXuogPULXMIwG89cCsBL1kxxI+1c0yXQREN9daiVk8rJeJFPDjJnl0XwpBHG9zcC69hMe6
	G3tUG3NEHHfZ0xvGb+1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRqT-0000000DVBU-01C3;
	Thu, 10 Dec 2026 00:17:13 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq7-0000000DUmR-2T4c
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:52 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38692f62b22so3123193eec.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861811; x=1797466611; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=sblGyeM4uymPYdecimJzGqGzbyzowNgLNLic3bD8lbij1ndepbA56IAmdNSkBRFCk6
         Qy8oA+Ap2bxeglHmWvktaxn59oSnw+F066ZvnWtuCHixDx3WtbTGMICMya/tchyHJSUo
         v7bEsgHUB0PDx/V/Lp/CGDIk4DZkqw0i0QWs1q4YIheA91CCAwSOzf8nIaoQdsYeKT15
         Nfs6kcrpJhjj9D7Tm4nZzRv7hfv1/HwIFzNNE78+zaEkI7VsdJffYXkLooFz6Xut6PCN
         kIsgGlnVKBPkd3a08Ug9qHGESeAqPYNcOLAv/HFdMno+6reVZsr1x92VsDMVPI4c474A
         Jkkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861811; x=1797466611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=KlyoKMnoEBzizQhDaJMTIe0wTg3w9DU7kb2kNvzeYXxZqciEJshCLRardHz2LR6GdI
         Fe6nmQwx85X6KwaZXP0b6eXsOnvyqBccHRj9XLxlRIB7t89E0Xlif/yoiw/cpjR8VmfV
         a9/E6o+amBVGui1vZMP1Sb4FLaQQCLZ5r/k8T9FX7jhzlY43hNYCPtLuOdXi1rym5/0H
         qdmEFnYFEWsWB6asX4dyyifvjR4lDOWgaWfBdMLPlL9smxlj3vzNQmK2kPhks3/vYkTL
         wDGDavClT8mwncHluQxoupX8Y6hFP14FAj2cF6/NAQGY3w1vzLfcQ4ncLDMrnxZBkxOK
         dzSA==
X-Forwarded-Encrypted: i=1; AL+hErF9T4JucpcSxj4KMIz0RW7anTEtLi1pVoG7UjHt/748NlJrsnrPm8TeI+ntatvKiJamTuBlBuw+5lPNb0bJZg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFBVbs+dKh3dyZwfQbJP5wSSuzPg95bqEq8QylVBLntjZR6A1VY
	KsdmoN58RKjwYFtVPLOHHWC59Tn2ENefW7i1AsB0EB4sB8P0JV37IFFF
X-Gm-Gg: AZFdTZdJSm9R0TJruVXqu3GfKxCAf6vIAXnVByy7xxsS30O8bIrnNqDX9w1pGD1s01f
	V1LgXg8uErqrYIqPjy/XB3DPeL0wS4sf1kROGTHIvEeZ2WiAvXLS/7h093mtiqwN9OKeRxMWzEy
	NPadRDnkKdBRutuBY3dOJOS9VIa7niVpDtPXyd1tVhqbd+r78bMof9eC7YVuaosgTHOcww7mkWj
	atsBg97yjtIU0dqKc6WsJJCSv2/WWZ+OMAl1EgO8O1rJfg5k+Rf0hoHlecM4TbYKIfYiPYsRYCH
	S8xnUaM085eofhYKVmMmYhsim75Lyw7s7grLq18MC03jNxo8fdg7AWLmhbwtNQxfE6XmKCkOiMx
	28FdnhHg4756Tifa+m+LO3/chQ/Mp8nPUTUddNLE9m1FDKCBrCFUC0ngQ5H07h3aY0kn8VWj/71
	DkIlpUdjMlGIs+LW+kM58e5jM30TadQ3/417TzVOTy7YnffVcFNBVmVJKLSBlaDfIo6SwVQrbbT
	q8G1cH9o2NmXK8DFruDe2HXiQyO5ltp6+ZzZWjS/l2rvziEatXnXiVCPwNbbwTSFeqjkakhZ2i4
	YztLSbQBJz/iLMuIBvWihDh6omL5nSnbx+yCk6Nsok+fhOdNfJ28pySpBm4pcp2TU6H4o/6aTfM
	bo4gfVnJ5qmpjncn1M5KoeY1+/UmCHkYcHaLK91mWAXLBsKOtaZ+YDe6qdmTTSDYQLEA8tTmu2w
	JRld0SLG5O2vfn3pXBnL8tXwvv
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id 5a478bee46e88-389bc408b77mr4081342eec.2.1796861810698;
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 8/9] wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
Date: Wed,  9 Dec 2026 16:16:18 -0800
Message-ID: <20261210001619.110708-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161651_638241_08025F83 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and queue a USB reset instead. The reset unbinds the
driver, which frees them while unregistering, and probes the device
again.

Tested on an MT7612U by making the init fail during a pm_test=devices
suspend cycle: the device was reset, probed again and reassociated, with
no oops. mt76x0u is not tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 9 ++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index e4df8f1716d7..b9f20b6a6fd1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -334,7 +334,14 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		ret);
+	usb_queue_reset_device(usb_intf);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 2809dbf18faa..f3f679c048fe 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -152,7 +152,14 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		err);
+	usb_queue_reset_device(intf);
 	return err;
 }
 
-- 
2.56.1


