Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA13F606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0QYuoRw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrEZsrR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=; b=K0QYuoRwlYAqbI
	n620N/RQoql4a0Q41qJLHfK/bB6JO2lmNMWpb+rCQoRRdaQZFuESXD8dahlYRoSi+KCKm/llm31qx
	9GVUSyY2fSMMxPkonjiyLz3hLNlfmkj95r7+kNWEFlWKoYRjN+l6Uv0BWDFo1Hi1OB05XAnVL1YJo
	4VD2m3JQjZ/uW4aknVZAzsXhzCf4ZOuBRkOdNPtuSsOdYbP/DjL05kQNsljOKh/e0AHcO/caxqk3D
	PrBEEO/yCTPpSh6ggJG5/+ZlKjdLY+G5rNo6D7BeGIV8xKxlwJLJUgS7hdkGmifRLc6JhqKEnw+cK
	KnemN+Tj+wObxCzvQypA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgng5-0000000FcAG-0y0o;
	Thu, 24 Dec 2026 18:36:37 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgng2-0000000Fc99-1oSJ
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:36:36 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 46e09a7af769-8667f7cff71so1201347a34.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137393; x=1798742193; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=vrEZsrR41PjtjH2iM0Ab1tJ0WhQmYJdnP1mxZk4t0wR1c2IG9nlctn6SeZ+3Sf3zHh
         ZCNk9/RD6s7gAOTnWn2Dtmib9SKHCrcBARtKGqg+X2gPc0JBWCbAZ2Ovtj3bQNn2iw9Z
         7EE9WOsizOVa9HPwC83hFkS9C7sDPyAbPRMI0jkrvMAax0H6gx9ZUQRYJB4zipixUn4M
         RtQLdm2uwkn6YLfWsfzNkJ9k2qzqgkx3FkljdGnTPZdBYoZecrUtenG5zxHEC2xg9yfb
         lL6Av9EmjwEfFC8DaLQOtlYkcR7mqYVxN4xc9jmG+TI/T4FSYmtIyw9ezwtrZHunfXX5
         XYrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137393; x=1798742193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kReCUXe0Imny7MOttAlQ8xzUnCGy9ldymfzQU0Hoyaw=;
        b=oGQAREFmc9up44ogMFuOe7gC2/xqZHyAmY5bYYS0gtHpkJAwX+pDGTL210rkm4YgKO
         TU45NUWX3HTVtKAJjHOSDMsqh0LGJiaUXql+XJIB5tpN+DsN9BlEWPi8Xo4yWSuk2SFm
         NOFggrNDbIyAsDqj8ESgvo+2OSfj7z2x8rzSMDPVgGfgfZ1P9kWX+q0uO9D24PlrNqaw
         VVzkMpe0VlngswQIs3+oR/djgkRP1lyauGVJzB4bwJzdO1SFoTfRRvaB/jGfgTKoecm8
         BItgr0WZfDEd9p4aAODKX5piuNZQspQUwM14oKajp9pxJdsaqKcVQsZusnFO3Wgx7pvj
         vrhw==
X-Forwarded-Encrypted: i=1; AL+hErEpGg/MvGIZR3ZZ3MDoGs2sp48MkgbUvYGJjU3rPHEKlmEVK4ngpkpkkv+vNpBwtIXCjeoR/ORszXeH0Jj3sQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKiq/mPKhPVbvrUKvtM56scx7L6fxL3lhPlZT6TbnOLkLRPVH0
	akIyzryYZ/Q2iUzkL6cVEKcysGILi6E6qYmPq4xXRvc4Q+fTYm0jlhq4
X-Gm-Gg: AZFdTZfnUmxVo0M0ebQfOUPnS53vB+IRdqC5ODVN9RMIRvRc4CaOd0ZFLV/0p7eeqd/
	AnQoZctSEwxI830pfJELEaaIkZyWT7ISVvtG2fxcbsu7uicsVDu86fnQp/kPDmtvVwCyXKihDhr
	EzVfQluOidnx3TLBJH9LiJj5K1NNXP6yL+ce5Vb6bl8AnplnUth5d7IAnIM6WKVazw7bLTHb9EI
	fLiv/7GoFBonyUVVH+VkJUbiQ32tUWM3QBYqW+0fizPjNjtE8eTMPQi0Xq2+F8mhNUhVDiOamZ6
	lQW/Ae7dZRz3QplAtA4WnH0IMeJQT70Ek0FDnOWdrFvgLbfDdOq6axA6DAsRSAkw2FLgtYDkEsP
	bzB4eghEuBcNwK5IHlaJIToBxFBkb7DTjx0Q0xXxhx+jkQ03+mMn4cQOfK9IIh55yMs09SLYyOH
	VyVCz0pXcVhWT5JeQ2xS8pA9iT4hDbgiI5k7ztWMVzaqIzu074ddSRUSZkzyTEjlzxVYXjv0ruQ
	h7cMRPRz06/kDXN0rczl8crxa3Dd0ZBBfBOBdi4gXNwiM6TOYJCYrGMo479St+eDGLYbw9Km9lN
	hSVDn68LDU9ZfG/jt1Dx5K4ypW5fIl01vPiWaLyqS9s15GtoDSznDmM8
X-Received: by 2002:a05:6820:c84:b0:72a:b3da:58f0 with SMTP id 006d021491bc7-73ac59045b2mr7350133eaf.32.1798137393074;
        Thu, 24 Dec 2026 10:36:33 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73533a37552sm9624630eaf.0.2026.12.24.10.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:36:32 -0800 (PST)
Message-ID: <871db1ec-8e4f-4ae3-af62-8b4affdcb32b@gmail.com>
Date: Thu, 24 Dec 2026 12:36:30 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZz9bgASf9vcxqi@lore-desk>
Subject: Re: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works off
 a suspended chip
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZz9bgASf9vcxqi@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_103634_475806_03B8C8BD 
X-CRM114-Status: UNSURE (   7.23  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

> this can occur just if (!mt7615_dev_running()), right? Please add it in that
> block

Ack. Will do in v2.

> I guess it is enough to check it inside mt7615_mutex_acquire() critical section
> since MT76_STATE_SUSPEND is set holding the mutex.

For the MCU commands, yes. I believe the outer check was there because 
mt7615_mutex_acquire() also wakes the chip up if the firmware owns it, 
and that would undo the suspend. In v2 I'll drop the outer checks and 
set pm.suspended in mt7663s_suspend() instead, as mt7921s does, so that 
mt76_connac_pm_wake() leaves the chip alone.

Thanks,
Ryan Brue

