Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983CA606A333
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 23:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P4/Cd0A7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMuJpeox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=; b=P4/Cd0A7qljffBze/fzgDusAgV
	L9Kn12V+KNqlzRqIWv40qyXQpEMkhsJXfhg5ZHcxS/BEmXj/L59N+vWZ3jU6Z6/rkPEecg81+XkYi
	ANOXZQYtNBV1ZY3xTZ6w+NNbneu1D3zRao6LGTEyiP8gbYahr7lukPWJdt32RTISl8Fac/vsA9ecd
	DjGJPiYKX5Q0Zxw2SGIivXMVAExJr2tiUpA5acuGQvOCi0kZW6Glz9R06RBHtNK0M2DQJHCPsJXbm
	oVLJvuXFMBmRNbEhjspwbL5LvIEwFoHyEHdSJRLGnhV2cuXO0eSmxxsqrxM53jiDc/p5kuY2n+aOg
	VKOPChCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiSu-00000007lzg-3lRo;
	Mon, 07 Dec 2026 23:49:52 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiSs-00000007lyy-1FTc
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 23:49:51 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-71ae5389c00so2425633eaf.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 15:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687389; cv=none;
        d=google.com; s=arc-20260327;
        b=ClGdbe4YIUFdhASV9IKbWww114RkNBxxyotLA14KMH5kG70iBwg4ZV9pdQgo1KgiFB
         ysa9XJjfLQGB5BwqpQnXN98Dx1L510DNdxC1NXfworIo2qNQo52m8ZHLfuLBkRWrZosr
         U98qo+xO0vjJNdOfUkoQsXH7I+w+aFoPNEwScZJqJV1TYbMo+wm+m1mSg+mtiDKlZwRc
         65bFI7AgH+PY0tb+6Jay+h9IQ/072IPKPv/1uSKr0VJHx6j5Kc86IFc3Xcs6CQoirYxh
         m2U5DhAx3YkFmMTjOY8jcXyS+0lo+eNqGWt3b5owVSsZPFGln/RiPpg+mKljGn229AgX
         mr5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        fh=rnMViXgZGEgWrDvc+ePCk/SdEQDBZLbDqBy1HchATdw=;
        b=WNHEC/Juj//k5kb1KdIKh9BvSr60qDrWM8Ez1p2j0zV6igBUknHF6m7PJOkr5nkQmV
         JiE2xdWU9rwvjf4cqKFoxT1GTlrLTAJnG0gzuyDvw4PGANeqrQ1yzW+Fk5oucX3tAScQ
         4M55F9n5D2ZdCK3QDiMFvSEE3JxZYfvm0hyxN/1hEiLox8n7WzOY19N59CtcSyZ6dvos
         D988Px5UR5MPFAiqAM+ZUSsPRb8PooJnoUXdxtdkotNHgHnIlzKKWrSeppWfC4hEBL4V
         owWaTw47iJLOBRTTIn7vqAj15dZk0xKngyAx9VF+zHZxS6gTWCNdmc6jvsYNR4z1UrX+
         FSUQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687389; x=1797292189; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        b=kMuJpeoxFLVA6kwTO+6Bf84nBzQe/PbloFkpRflCqETOPKLg5om7H4Jr1FnL5dnt3t
         lyaXRAfhYoj5bnTMI4CBCQlLXmLRH1vR7CuVEDx5ntcmCbwMWbtNXwr2CKrkqEqHpY30
         /dCgAKJJYoiVfEBXQ/V8kIW7vmUdz5LjdcOleanaudRewz4k/aKmugBliR9yUxySFP5e
         DNd5vtR/SvO75nzo85/iVV7YOOJk0XpJiHRlrwLMgS99iHgeM2bscuyrA184w8+LSULr
         CFgsQkjVGLFzKlvHtK0FSa+721DLfFw+LpN1dbfT25aORqefB9lLEKSjchwPyUfUEJB9
         dhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687389; x=1797292189;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        b=iQ80o/YvSxVW+HXjQxS/ISs5iONCV1jSBReYUOGIoBMlkS6K/oIb9kDfn2gijQaEZU
         X83SAd5Ga/2MQ8gB08tpkHAIxWXsIGEpOOTubuStSULlHqJS0DOoihjx87xjcdLqHurS
         rGVLpz97jAf/6SVlsqDzga+r6vFOjyhSjQQP30wGGU4C/A/vNrgROf7PNx6zfxDNNFep
         FLXJ6SzDZSco5SK6OX7PwVrHH0csZwmQZhLFgUiqOgUcHBwLdGGX37BYpJhbVgC88Isj
         Qx2myDQBSa+bygf+d5RMhDTp/hRpPN6WOaifsuow8R8Pz4s8KpbaRqFqGm5bO8Spa2mH
         5MiQ==
X-Gm-Message-State: APuU4Z+YU2RKHrsEY2jBAyAaWa/zxcpxFWpZFPiQJCMCeObBHOOUyZ0i
	SomFKC6in+aXhxKLQZqatP2GO4aho9RvYEzTvvFtsgFHZYPck1pkCP0taX8RyZdRelN+QJmJfYe
	9VUB8PzoBKRLB42mo4gt0YunCNqv5iQWOjGFIz8bK
X-Gm-Gg: AZFdTZfZCgk4TYmI4M8DVE2H2TNPmeC3IbbfIX6PGBktZwP31DmNpxJWC6/i47onaNC
	yWoRGerMYqPJQQWfohgs6sWaXF0hSQnDhAX63XM7nhp+8vDaqgFQh/l1ekFcXPETPNkgK7xETII
	sOvSbTwyTOJI7D5Kpfw6hwIlqX/qXCw3CUFhrGP9Cc/xrTTfo7kuUTNxAb4O/JjV6j1pPXt8PnW
	KD1J01/jtC4Mqmo0Vp9MbiEyMKRXz6FIHjHssqA8PjgjhmcerH59P+c9kpNFWf2krtfQiLYwglR
	hcWXj5GDs/JAno789Tvf/FwC966VTHpKmOET2RKvXG7fo1Yj7O53bWkrO/tL1mbaeD6REDWGsRG
	foz+fYOKpYPhgj9yIR4+RIIosOLtK5LqFkFA=
X-Received: by 2002:a05:6820:1344:b0:716:b9a3:e7ae with SMTP id
 006d021491bc7-71bf2071dd9mr9535099eaf.15.1796687388624; Mon, 07 Dec 2026
 15:49:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: David Stringfellow <macg4dave@gmail.com>
Date: Mon, 7 Dec 2026 23:49:48 +0000
X-Gm-Features: Aa3M54qvCkLO5ICIE9SjWQPvYyGdk8UBQbrRnu0_iBvm9SlDHjdyoR7iCDKIgIE
Message-ID: <CAHgqfrWJvhApTHzckpRNXHzJ=6wJjWDK3aGrFRydrfbh8YSXbQ@mail.gmail.com>
Subject: [BUG] soc: mediatek: MT8186 SVS GPU INIT02 results clamp all OPPs to
 600 mV
To: linux-mediatek@lists.infradead.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154950_371569_11522CF8 
X-CRM114-Status: UNSURE (   6.56  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We observed a GPU SVS calibration problem on a Lenovo Magneton
Chromebook (MediaTek MT8186) running TillyOS with Linux 7.3.4.

After correcting a separate thermal-zone naming mismatch in the SVS
driver, the GPU bank's INIT02 results were all 0x20 (600 mV), including
the 850 MHz OPP whose device-tree voltage is 800 mV.

As a downstream workaround, we disable the GPU SVS bank so the GPU
continues to use its original device-tree voltages. All 16 GPU OPP
voltages were unchanged after a clean boot with this workaround.

This is an observation from one device using a locally modified
driver. We have not established the cause of the GPU calibration
behaviour or whether other MT8186 devices are affected.

Tracking issue and supporting notes:
https://github.com/macg4dave/TillyOS/issues/31
https://github.com/macg4dave/TillyOS/issues/31#issuecomment-7469618276

Downstream patches:
https://github.com/macg4dave/TillyOS/tree/960f59fa/systems/chromebook_corsola/installer/overlay/usr/share/tillyos/dkms/tillyos-mtk-svs-7.3.4%2Bcpu1/patches

Is this a known limitation of the MT8186 GPU SVS implementation, or
are there specific calibration registers or diagnostics that would
help investigate it?

Thanks,
Dave
TillyOS

