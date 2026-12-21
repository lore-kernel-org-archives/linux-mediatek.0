Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76403606A336
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 08:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e4sdD7kT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ynvtbs9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=e4sdD7kTdY0p5x
	vXMkfz1vIyQLXgrCZwN5SeKDcI9rifcJITmhtdiqWgSKwa9TW3uuS8JJfKsWK0dQL9i2j2dtSMZC+
	asFxiRZvIcexiLG76gE4vVr0RlkaKKrdt+pq2ukaTPYNgPmDmbca2EML1ylLb1MwkUyC+DWpfqv5N
	dsGUURJwZ8GwlJPWZv5lZeJRW8zOSFQDA/PU/CmiARji/DrimK2u97eE59qhryVc7gNyZpW7ewcwj
	u5LPe1E9+CLxXXvzRXeXZtHByD9mnbZ9NVvGYlkYGgcelDuwshSa65xdd6aiHsOxKpGLq15iceKiW
	hSPgViD8Kl4sjZKUhHtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYqm-00000007TlQ-0kqa;
	Mon, 21 Dec 2026 08:34:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYqj-00000007Tk6-2HL1
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 08:34:30 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pYn82421519
	for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 08:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=mn+FcWZpKGG89Wne
	rLXfPRM+FiQDRlH/oQOdsi725kZ6c9UPv2neMDuZCqMfwiQ21IcwSxYKZQ8NiLi8
	av5BBlwZkXiVwOguX/uQh9yBpNGiN31yQiNklmDVCG8jBP3cSwwBhZVMfh1CJZYt
	G20xt6k7Ec6fx58q1s8CtY6olgKzGYOjiYXByF2DZD7lRPsQHQ/qlIeKZwRWVEpM
	M/14kKtPpo7cuhHJxTInNo67yaWYL7/6irh1NhzhaNp+ItBKBRr4COj4UDKWBrBI
	k1lrI6tUtrLNq9sI3rw+wip9yFIcVyseQaKDouXKaeCPcCiVXGxT6Ryfy9X0a8AJ
	gBlyDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrcqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 08:34:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso747026285a.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 00:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842066; cv=none;
        d=google.com; s=arc-20260327;
        b=WNDIrKvv+hR4yu8kcEzf2I14PzsfSymAT1JNFmWkYy8SyEFTdkAAqJ6uSjC4rm/MNg
         GqSgbngCcT6TerIKBFEaWkpKi7fUwfKNuKmjC/C5f7qQFHgcprmpWkidJWQzIbbXuFQu
         gIdJkSLexzz+qM2pBldqedpA9BJnIhZZuyewt0PTvnBb7B4nHRPuhn9qf2ZvEWK2qcoX
         2ldJMaqi68B0n2Zf1mxs0WffJpSJDcinO0oKNERwtdQ1rFMfwD9+l8sITHh7wSJoTpjK
         J2RuoYZzS0Wy2CMmKdV2Nooau9yWq3hzagmMQEzp0Mej0t5PL1B6HRm0msMCYCZRoc+E
         0lZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        fh=wweoL718DxCzaiI2WrVVFJK4D1cDdf/TffFnndF/bck=;
        b=O777+QMUgz5SlyojWt+SbDv873L9aJbQ84BFkOJBd6PShvIv+vsIK/7Scme2cQMiLE
         TlrglrYNXtwpQksgS0v8UWykiNe02qjqx3yQwIgLX7FSHVolX5I+46h9mjAx2ufYBO89
         Kx4YyU2h7DoPEnnztIKFHNUYA0ltxJe+16NwZbDu8zjVSTIhDpHIdDcNkBZ+i7dC2fDs
         MMPeef0/zNY5YbSVpj/YArnA2sK6Q9b0+uWxVGVrZey6614wUvKSCMbiB75U66VGAFCr
         o6amqj5CCHCvADfUIBBAwHk2fxjNB0NpOx/BsSG8mchadN41ufpzwmoVkNwLCGeXhQ/N
         BajQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842066; x=1798446866; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=Ynvtbs9MjuxKMfGYUDkb0uZfxliw07Sxi77JYJ/ZT5NKQ6ev4DycRB77SgyKa0PuLp
         lBo/lwS1JLv1nEvx3/EpEFsZKEqI21LQuDd95dKivga89A2ysis3Vb45Zp3bZ5GG6B4f
         QdhRc5u0W54ESMBCJHQ+2E3Lb452+0t8e4F5nAbhiRZuXVFdqGwhjjX23hizeBxSROWC
         tTPEAtHQXqOM8uPE6fjp7cm7UCtUMYHnl6wsEeh0FeeNVl48/cFZ7xV8UBUe3wD+vUfu
         xKJcap73dbGBio8aq+Xo+HBDSFKR8iq1d7gIWBdhAD5Sv7SdP7laLAT6VwJTyvh8WK6d
         s/og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842066; x=1798446866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=axArXsJavEAn28A0Ji1iXl12Arp0TZ+yFBXjobMGUJIdv33FX386XyAZZLUjOQFZNh
         peh2rTZFrFs7sa7rf57AFaH6WC4ZBp/nHMy7bPGuNwhl7Ji0VdMk4mM6dL0nXWQr3l6j
         lvXalE6eXHA4E2GBkBBWYy0pn192MZ1mdi0VYMCG+hHiJH+kzoo/quDNKa8raFIzz3+N
         XNQFZgGbnH4j0hsPoFezfo4Ar92KZFCX8TOrWsecXyA2beSWgsrh7vNwpswt+e1cczLh
         4OLpIg8GlZ1iYPCU7+b9vrqx8vWhwofrwlMPx1QoIGp/z0tJM75zHIKAAGCmLkfL8QtJ
         Beug==
X-Forwarded-Encrypted: i=1; AL+hErH6odpzh1Lyu08uHCPZrklZqHgZB3d0my6LJ/iZwJfyprZdhNDUACplgjHe5XEpjL5R1antS8w29/4yhpZvOw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFHYv0hrIbJK1MktkdrYL8ni3/yVsM6YF/1XIS5M4b5vVuHaxNA
	B/DlXj0mDsWM7I0uCNyvHwozOksI7KWTVE2+n1GbaeuwqqTbekiyaULHYkC6cwcGSC9T8jB3BLv
	OqdCtC1EKYYStJs4I0VEFP6h8jYy5kZRGz5YKJEsTyXZThnrYykiueiRbiluhC6GIAiYu5QnSZJ
	nSv7LtpDf67KNSRBNM7ta1ta7+eLgoVCa1p/CqQloTm4eM9/391g==
X-Gm-Gg: AZFdTZejZh1HzIpGT/AwtXab08ZaStc9QbpBGe8bgXY1Mh5z1QlfFHxGNdWUdk+clZ9
	4kRAmM2pJxjknHJEQKyc636PrBUz+R+iYqHXAbWBoNq+52mTc/7H8zb9YemkKJLaCPCXQcosBFg
	Ia3x/CCtMRHcR8fVSlMwu4sLbVdjYPbTYkClM9f1nAEDQRCyEnNqEqLiRhGP3LJjSuFU51Gh6gB
	5SUpOH7+me7n65LJWilfiilfqAFhltdvKkk8LZfbrmME+qHzYQqGdxWsNf8X99FH7zEc4fweNgA
	wFg1WOk/mXwQBZ38ETamG32fd9CV9Ocgc8CBx5Y=
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id af79cd13be357-951def4f788mr1188934985a.26.1797842066377;
        Mon, 21 Dec 2026 00:34:26 -0800 (PST)
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-951def4f788mr1188931985a.26.1797842065909; Mon, 21 Dec 2026
 00:34:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com> <CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
 <4e54025ee70546f39babd5004ef03f1c@compal.com> <3c149736a33c4167a79f7075c0fdbac1@compal.com>
In-Reply-To: <3c149736a33c4167a79f7075c0fdbac1@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:14 +0100
X-Gm-Features: Aa3M54rIL9AD0hHV-gAv5hg4-D-DSBgBPk92kY-eeR4Hq-eMvCiHq1lY71rzobE
Message-ID: <CAFEp6-2Qwc6VNKjCSDTVG6u4d3Fr6OWaC-w1VNgjiXNWgcrNsw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 52jzF6k-7ObIT3ZwnhpI9r1z7xoFGGKQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX2AJ5A7F0JGxT
 Tbo6LuA/jf8kZz71lP2NNe6kUVQjSR+YSKvE3+upkpDhUC5U67rZmETPs2hp3kBJM183aSaoMkk
 NdWfXE9FtSFBLeGZDGl4OYrsWAR2/gE=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28e493 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=3D83DlupAAAA:8 a=ki05GnRKlmFDKk88b7kA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-ORIG-GUID: 52jzF6k-7ObIT3ZwnhpI9r1z7xoFGGKQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXxcM49zl8Riz0
 WkSyQWNpEqMvtqeK8Bg3M5y3+pkPMtIPZaTNfGZ2R3h3fuZoPUo+j4xUyK0KNvlTRCvtvgYgZw/
 Frcr1lOnnkTVImr3ypcHqlO4Wc813ssiGlyPMmznnQB6k9cJbiHsE2q8OejjJjit55CyG+FcSkP
 mchbjXfe4rJviytbijb8WtNl57fjMqXhamkg0cRfsOaiR/i3u58BP299qM7OW8jbE512Wl2qa4i
 Z8ZbZPedHRy/fuy+nsaLcSImkin2kYyEh2w4ES3nIRBORImXRhDIyzcaXCJlDircRrxNVlt5ASD
 RYWFwD5WvLPq+drCb5E1D+S1Cnez5vhlSEAijZ4opwmsKZTPDcV2+fZLwlKCMaSSkgwK3qGNb9K
 lrX0+l2bzhcimNsbrIC2hbAEA7LW/m9UGeFpzKUxpTBHZxk4GRGoDD5/LdJ/uJ+lWU7RPl3kgLK
 AJsCRp3s5SrLNnKgXvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003429_578131_ACC9F38B 
X-CRM114-Status: GOOD (  26.12  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 8:06=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Sat, Dec 19, 2026 at 9:25 AM Wu. JackBB (GSM) <JackBB_Wu@compal.com> w=
rote:
> > I assume I should address this in V16 by moving all the information
> > intended for Sashiko into that section and keeping the commit message
> > concise. Is that correct?
>
> Hi Loic,
>
> To make this concrete, here is the shortened commit message for v16:
>
>   net: wwan: t9xx: Add FSM thread
>
>   The FSM (Finite-state Machine) thread synchronizes the actions of the
>   other modules. Events from the device or the OS are appended to an
>   event queue and handled one at a time; after each state transition the
>   FSM notifies the modules that registered for it. The states are OFF,
>   ON, BOOTUP and READY.
>
>   The FSM also runs the HS1/HS2/HS3 runtime feature handshake: when the
>   device reports that it is ready, the host opens the control port, sends
>   HS1 with the features it supports, parses the HS2 reply and confirms
>   with HS3. MD and SAP each run this sequence, and the FSM enters READY
>   once both are done (MD alone on an MD-only device).
>
>   The other modules follow the state transitions:
>    - the transport layer is initialized on ON;
>    - CLDMA is brought up on BOOTUP, which allocates its DMA pools and
>      workqueue and registers its MSI-X interrupt, and torn down on OFF;
>    - the port manager enables the control port of the side that is
>      handshaking on BOOTUP and disables every port on OFF.
>
>   Registering the CLDMA interrupt is what makes the TX and RX completion
>   paths of the earlier patches run, so this patch also adds the interrupt
>   handler, the recovery from a queue error and the quiesce step that
>   teardown needs before the queues are freed.
>
>   A modem that resets by itself while the driver is bound is not handled
>   by this series: the device has to be rebound.

This looks much more understandable and readable like this.

> The removed details are covered by code comments or move below the
> "---" line. If this is OK, I will do the same for the other patches.

Yes, that's fine.


Regards,
Loic

