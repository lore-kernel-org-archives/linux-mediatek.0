Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CCF606A683
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 10:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EkV9hHCs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4lSk9Yy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=; b=EkV9hHCsr6au2bU/M/zC3iOAge
	xSQNiYvUnfdZEBViOLXrPhmBqVnNzqgc5DyP6J1ol1QcEtN5E6pTKrHkm8VDAn0PTar/a1aBymMf6
	VIbGXCUIR5QwFIocWGHrlyOOhkcJGlFuNb0kQq0RWBr/zLm7e7lCJcA6CiaMQUojk85mkeeney0Be
	LUo3QvQ3EvEsi9cT59beRiFAFiKvuR/wEbFRnLY5RWca/Lc19ZuWiVU3+i2+OU4Qe1ita2x/UVc4S
	Vr/CV00u+lIgfe3+m8MmonkkcDZvRR3c2ejFMV6+pOGrbsgiU9d/2lYICl/lfLJ5tKwIP8QTzEZOV
	gKZe67WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDpG-000000000fT-05gp;
	Thu, 31 Dec 2026 10:56:06 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDpD-000000000f5-1nsb
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 10:56:04 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efb90d8790so5105744f8f.0
        for <linux-mediatek@lists.infradead.org>; Thu, 31 Dec 2026 02:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798714561; cv=none;
        d=google.com; s=arc-20260327;
        b=U6QYvwEEsyjRYW74HhQlxaXhHUaHCGLCHFZOkDyb7uJyEqQy01PRGGRiYkqOmSxPrn
         nIDqdVfyFUy4SwUCb3UaH8LJNmvVcvc6EaOoZiwjZR1NWHY5gm8FQCpgiftJfbLsGQg4
         X2U/GZ8+PldnVEMIU4CC8yCgmaphg/Vh8yj0GoDAolg+4ADbPvxIEeWrBfrALD0Bht1I
         1CoT3svQ0w9Q6QhdA/R609grBcvUdzJ+29g4j0bHMw+TcAWLdZgwPRG/W/s2r+oqE7zG
         ld0wtEBJe0Y4QXzduYOLqleAQnCo/MmbWaSNHPIJ04e9D10Tc59gbKsT9BjQwfv370qb
         Ggow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
        fh=+utdCCh504Vy0O7v2XnuAV8omIB1g84QFHDkmD0iK20=;
        b=K3mpuZzrgpImC8m/yVOtKyrifIhI3C8dYTb8IuajWS0wWrCn6T3UAJYzzAvRpq8gd0
         MtWWuVfnnqbzBpVuYLvelvZrwe2CGugVLa4knXevl1kdyMKuQCvVbGfDUPr9DZOm3Lob
         lmw1Dc5cNAwRZ9LLVKE7JRGXHUFu+zXIH6OHkFqCogX2ZUlV+b+v4oqlQcfFA7MhcM51
         ncrloIshFXgW96kEn1vq1Z0CKaURmhCZ72++Ma/oExkPm9sBGIxgwJNUkW6UoHbnyUeU
         uYVRrxF6lRQykg4btzBD5GXovUoCr8kj2vlA4Gky/CxOMBBMsKoHl+TJ1mJvla3g4ztj
         B0nA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714561; x=1799319361; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
        b=e4lSk9Yyjk5dyREACJ9OGHD+aRDz3ainNLN4h+DOqwaBxdvBmRNKDTpOjB0F7YIZEr
         7LljqZL4ZkNhO3K5e8Khii2SeN5GW0WDbDvLCuffcxbhM1Q0/Li7cQ9pStvNUmJ0tk66
         23HvFzvtQEIjcAnPlT67PXHRuQL17Dsm8UdK9zzL7XafsLqQxga9eoHUVnFnP6nG8qta
         aEQ1YfGCVy/W9EFQHlM5ZGKLEAk85zQaWiBXV8+SxckBqwSbjFTWv7vSAwVdN8AW8R99
         g6xU+/dR9nVyPFwqXrgdeuhp/yAc5vovJ5CEmsjj3A86TouCJOZyH3QASF6vbXo+KhYZ
         Vxqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714561; x=1799319361;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YYis1tA+q6zEkvoJu9tZ5N0BDwC3MP1e/Q90p+jYZgk=;
        b=MLzBcZHh0d/SkpRmZKNauRmrYOpbeTYXusNxYqp5VAHEmUZjx8TkTXz8fKmLIsFUDD
         LSb05iaoq5Wccy1FkRRRxHm5++4/sUZQJmnTj98bNMkBwqwbvRXY4sTbBOC4FfHRFCIi
         GvgvFH10n3WWq65ETyhY56R8wZvcotqwRlz7nwkhha9S++FsuDHktq6xoRKpq9O3HVXc
         U+i4HZZwMFylqWxR4QqZOK3c0QG3dnHXIMXvwR3QApIByIWDJHN5HpTgGxgPe0CQqNKO
         n/MnCBHJ3t7MvUqmX2dXxRpSxn8P9ZmX/ec/7YsbS0bgf4ZHkMnUpCwHek9ny7KLrLUw
         ZZvg==
X-Forwarded-Encrypted: i=1; AL+hErGjpaCoPC/x6a2e7ehzAu9C4Ryia6Ca3e+GmfVG5iCzuGvefm3iYC0AyR7Hll+lNqgmofMfSeMs/siU6DQU3Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQCU/yCrZhBTcxaZyrOUC03WuLpjkke6AuyhbW/XtXcyWLocql
	i8pY8hiKGTzsWC6rrptpi0WD0fI1g+wmjhSUxLKm2J2p3LCI8Gij0kuR4auuT6N6Vg4XjIKSMAx
	F2B+NsbGN8OzqP4i583GoAFztMqMgpUQ=
X-Gm-Gg: AZFdTZfx62A1EvFtNLXI+LsFybtydmUNTiWnjSb46Ajw74/WzaVkRw57tXKKXUMfFGN
	TaLY9YBqIDuQ8xnr2fas9qg+ZOusqzFLiOmTfvvG/TSQi+R/mFSjtJ9Vj8MgtrP5oK9Hj78mAj2
	fclFumHOuEi8+H7ba7KqJOn1rbi/bQhih3pUZ9g2Lu8eeSSWdb0Eamp/Zs2LCBO6MxOGJhBBByH
	tgjFppU0FshzPQ9lvCubUjy+8P5bOqI//Dybb8LxO1zFqjUg5+RspcIV3LDAdnY5Dhr1BxyQQTF
	Wxdi9+9rZygQdg0cRYxOy6M8REksM/0e5jdUPpJp6CEE7fCzSyZkbyFiMZELmUcdDUhMZpR8UBK
	YrBvMet0b0JLmMqThnFg8S33pskzq4hKloCT1h8zKl3i5S93Mtho4ZSWs2gSg8zJNnasNWo3++Q
	Pq/z2UPXZ0GEY+BtQ=
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id
 ffacd0b85a97d-4f157681706mr31930092f8f.39.1798714561586; Thu, 31 Dec 2026
 02:56:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230-mt7915-beacon-restart-v1-1-5c85381a8873@gmail.com>
In-Reply-To: <20261230-mt7915-beacon-restart-v1-1-5c85381a8873@gmail.com>
From: Christoph Krapp <achterin@gmail.com>
Date: Thu, 31 Dec 2026 11:55:49 +0100
X-Gm-Features: Aa3M54p4MLqDV7VRZLhGPjPnmX6x9NpWmq-pKD8x6HFPYON_odimH1DCjKgjohs
Message-ID: <CAEQ_Pow_Xs4yat-3UpnxZ_bzqDV8itDBg5=DpsAg8xpg8VtEdQ@mail.gmail.com>
Subject: Re: [PATCH mt76] wifi: mt76: mt7915: do not upload beacons before the
 BSS is set up again
To: achterin@gmail.com
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_025603_484204_B45EA47D 
X-CRM114-Status: GOOD (  10.71  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch also fixes another problem that the commit message does not
mention: after some full resets, the 5 GHz band stops sending beacons,
without any channel switch or color change.

In the failing resets I recorded, mac80211 passed a BSS_CHANGED_BEACON
update for the 5 GHz interface to the driver after the firmware was
reloaded, but before the interface was added again. The driver uploaded
the beacon at that point. The second upload, after the interface was
added, did not bring the beacons back. hostapd still reports the AP as
enabled and there is no error in the kernel log. Turning the AP off and
on helps.

A phone still finds the network in this state and can connect, but the
connection drops after a few seconds. With the patch, it connects and
stays connected after 20 full resets.

Full resets after which 5 GHz sent no beacons, on the same D-Link
DIR-X1550 A1 with the driver from this tree and no client connected:

without the patch   7 of 36
with the patch      0 of 25

It depends on the timing. With kernel messages on the serial console
turned off, it did not happen in 36 resets without the patch.

If you want this in the commit message, I can send a v2.

Best regards,
Christoph

