Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD029606A337
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4pi6FZw7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQryWW/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kYqjQ6yQIVVSksTgorrN/VnNn5cVOboxk981cARM2Ks=; b=4pi6FZw7q+vXj2
	UbOJLM+Rg5NS+9j27OjUgu4VLiekCIdrwaSg2PINfwtiHTEC89mim5rDSIZw6ZzYNZyNKnorK29nk
	0d3lasmOBOhrpMqvJ73FlvA5D2Srw5Vha2X0z8dQBdN3J+/CLeEPhBdz2D8PcbCVhTVkByvcR3bwB
	7uOUiUsJ13Bo0dLSJPPbtoYEA3dyveDu0GYbb1+FKDWE2327vxOjQSFm1J3TDKTDIlFM/zS57BiFv
	hKlY0Ieo1sgPBfbV/oq2tGGEPFlXsIHvNzrR/Wy8n7Xy7b3iWJK993eG3ZvJhybpcntf9uJt+eXF+
	/m85BzsiGYJRSkmvJtvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5HW-00000005UAI-2e5y;
	Mon, 30 Nov 2026 17:35:14 +0000
Received: from mail-oa2-x01.google.com ([2607:f8b0:4864:30::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Gi-00000005TkN-1Va5
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 17:34:26 +0000
Received: by mail-oa2-x01.google.com with SMTP id 586e51a60fabf-4511f6a63edso1049296fac.1
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 09:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060063; x=1796664863; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYqjQ6yQIVVSksTgorrN/VnNn5cVOboxk981cARM2Ks=;
        b=xQryWW/zTIXcEFcFytYTt+J5Jruf/IbTDF82vo0THvx6TajY7FlVwQ9yfh6IFsMuN+
         L5mPLO+VJ8w4C/zQl8xUmRe3n6uj9KZSzql8xl1L5XxoAHbob5xtueNyumJ8xiD4jZ0D
         sntDzjKR2t733+6zFKTOfRbiv9iBa/+jn0sJYWCDzVdpXyHZHuSUQr3ZIudSSuwG0B6X
         TQEiQcti8V444PwWae7S8sJ7eWpJlWjUtI+RTDYeNz30DtRfjppByJAaRlBrYPoF9gHA
         8mQj+Dekd7448BsWAL+FPM0xfcfF8ecplQvTC9+T7iq0KUu7K5KRgTcT2wLLBXfLzfCy
         Fibg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060063; x=1796664863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYqjQ6yQIVVSksTgorrN/VnNn5cVOboxk981cARM2Ks=;
        b=rj6eN9s0h3Q3mcsa80G9fGLJNgK4lrnVF+fQVkpk4AsWcwUheCudkFiMzmgRf8SmiQ
         SDc+CsqFn2ZhAfRSwpmsqLL1+u7rsYjSF3f52aUhclWB8/1mpn7dvXPxV8irQd4FJTm2
         wR25S3XR5npiCQn+CZyWOYACCGShMKHLlB/OXRhAF62hOvA6uqOl8GvnIn0E2hmQJ434
         vRdR7TMGswusGoOtnU1GP8b1TEuo4vRPt6hsLolC8foGpOWE++q6nq7Z54CoG6VcUqmi
         vYlJRnE1bQ7gG+X0arsUtyAocrE7zsVvkvpkmKfNWtJ6+S9kVIlAJ8pH4fmubLXQ5wck
         QRUA==
X-Forwarded-Encrypted: i=1; AL+hErHjEJqk+H67qPyo0cvuK1Dstctp+sHGx7xbCUK0I0thxLXhu8U8utLk8QzHYqvZ3oO1jd4CB2hi3tDYZcw8Vw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9D3/XawU4tOo+Pn+Oon6OIU5PJoWPs25ZU9lYR6wePSiSLO4pB
	b9zXdYTFlvLXs4rP46OR+jThxbkghTLoM1hYidttUb/DnNPimG0a7NdE
X-Gm-Gg: AZFdTZeDum/IVj66e87t7Qb4ilQb2s40mPpmfBlcAdOaT38EAyDZryHd6X5WEbPWMRa
	z182WqOClWCOibPvw3Xl9qpyrDqk6kb/FkSaA2efdeKVtrxDdiQRSATej0EhduY6DjLX8pgOO1Q
	hNhFn8xs3M25Bb5TyDECuPMcY15AjxFZxdI4GRIe1FT1MvrNXz6E2XhvTvI4dxmzTietn3+463K
	UiLtIhkA1S261RUPYR97zTT7HrK3RPNP8ZnriAjlaByUUKizRoHmLw4QoH6n3NB6RFkoMMKGUFc
	jL9yWXTUFdOtBzbet19ZUb6DuG5ajoVE4jHMnZUaoLcVC7pOPIHy3NtbUA/SZHY7zPyFvpVtSeL
	bhiqEh8xF1H9QzR4JDtymupfOFjMgK6H21zOAGO4p/PJXhjqyawMGYzop32PR7QRcl7KBLW0B7Z
	B5vSyHUG/bLc3JP2ky9HSFCjddQqJ0B6mHM6DVsNTtgVN9QqcNTpYlc0l15Ymie5xSRNpN2kFr8
	EMOMGG4NGUfdaOeeCTOrAZUN2AZQxnoNTN8WryeUBJ4XwCii4fy1i77KbsJ6WznkLCA3gCPs09s
	jggLOOli7zObSKbWPUjUmkqTi/rh3vJQ8YbFyafVNFi3XBkW5GNpvoCWHfuVyWnpUd/V/ujmrzl
	vZJMQnpRvtkHDN8xnblc=
X-Received: by 2002:a05:6820:612:b0:71b:7b70:6716 with SMTP id 006d021491bc7-71b7b70692emr14599683eaf.69.1796060063206;
        Mon, 30 Nov 2026 09:34:23 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:22 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:16 -0600
Subject: [PATCH 4/4] wifi: mt76: mt7615: restart mac_work when runtime PM
 is disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-4-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=1888;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=zLRgnW3F2SGNSGF+tHyX/X9diV83zrpvYsGMsid4Cm4=;
 b=aALjL8yuqW79iV4VTx8z5PHYKQIIaR8Ogij3EoeCgxH3FuAFqf5OBRtLpdUg4uHh1FFLduOni
 o2Q24LgWFeuA93oPdyYggWCSDKzh1aHDP26WcWxzrRp2yLlWQf+ZeTQ
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093424_567806_52CA06BB 
X-CRM114-Status: GOOD (  11.45  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With runtime PM enabled, mt76_connac_power_save_sched() cancels the
pending mac_work on every activity while the chip is awake, and only
mt7615_pm_wake_work() queues it again. Disabling runtime PM through
debugfs while the chip is awake leaves it cancelled: mt76_connac_pm_wake()
has nothing to wake, so nothing queues mac_work, and the channel survey,
MIB counters, SCS and the tx status timeout stay stopped until the next
channel change, start or resume.

Queue mac_work when runtime PM is turned off.

On an mt7663s, counting mt7615_mac_work in a function trace of an idle
link - 26 runs in 3 s with runtime PM off, none in 5 s with it on, and
none after switching it off again until a reconnect changed the channel.
With this change, 26-27 runs in 3 s right after switching it off
(immediately after enabling it, and after 5 s of it).

Fixes: b1bd7bb8121d ("mt76: connac: unschedule mac_work before going to sleep")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c
index 83cffa94bc0e..630f29069aa0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/debugfs.c
@@ -127,6 +127,13 @@ mt7615_pm_set(void *data, u64 val)
 
 	pm->enable = val;
 	mt76_connac_power_save_sched(&dev->mphy, pm);
+
+	/* With runtime PM on, mac_work is cancelled on activity and queued
+	 * again only on wakeup: restart it when runtime PM goes off.
+	 */
+	if (!val && test_bit(MT76_STATE_RUNNING, &dev->mphy.state))
+		ieee80211_queue_delayed_work(mt76_hw(dev), &dev->mphy.mac_work,
+					     mt7615_get_macwork_timeout(dev));
 out:
 	mutex_unlock(&dev->mt76.mutex);
 

-- 
2.56.1


