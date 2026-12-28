Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DC9606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 01:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vZeQL7CH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJM7Wm84
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=; b=vZeQL7CHpyLYGH1lAVhlEnvmrg
	7uYZ0tOEHVliX8ZnJouX/WAxmnGR+SV3S+JeO5rgpfD/yZB5T/Jp6MU7CxICYELFEBevdC0wEfhKE
	4X1M8B8qHUc5R7+zhIFqS4oSBY3isa+ccdH3c1UqZh1iI6IPOD3FZa94ZRQVxowzxHtyFFTyBt+vK
	0RS707MjLQxKk+o1Xny+Cao6aLYq2KctCsBlPBkYhobIzpEdJA8KdOdEhrqt+1i+2DkERLZ0+IVq+
	HW95sk9XT1UFluMPOSckClEbTzheHIBGRlp+SPnCdn2XdMT59Oe4vkyORmWm7hc/4g58MfCVanIKj
	GAtrtg3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzfS-00000001RAa-27in;
	Mon, 28 Dec 2026 01:36:54 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzfQ-00000001R9u-0NKv
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 01:36:53 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-68254272790so754213d50.2
        for <linux-mediatek@lists.infradead.org>; Sun, 27 Dec 2026 17:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798421810; cv=none;
        d=google.com; s=arc-20260327;
        b=J1Os9jpI+ef/XG4xl0jGMnXq/phNdlZVCOz9f9cL79oxX/ZFwYdeQWOlPnJKl74gQ4
         4LHKjvM9Q3yqAYqUGb3bWxa2/kY9uhKmyYMEns9BKVzuJO1OzSV4teTmGRe/4Ob6njtw
         k4vdQF8MXy2amQNRzhzSYr+mR74fElYparD8MLh5kpPq1QzYPAypGmksSiCY04Sk7/kk
         89cNlQUv7WJ5lDWQKPqm3z9GloOXZwxi9QSy3rT0OVz02ecZkr82NukFni3dwqUD2DjR
         N6M5Dl8GuV45T///8zcp+TvaoD0zg7FcZ0fSnqit2OVv9w5dseBG1DorR2006mCbkkpH
         yM5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        fh=swl3X4UDNVUqDflV4dqMoxxHnMiuCU3s5hFfMnOC/AU=;
        b=K45JLoyuqW1OS6CT+hTCSOzWDOevdpj31WC53IXUSxstS0KufNCPI0a+v98QLeZYEj
         SIjraY4W0BTWNBK2afA85pTsYN1mOsQf47SmW5lGH6Tf6UWTRPtyvHT+5S/yX381KRO0
         uAQGhcwk0wm8UC7uDbHgU8+ph3Y6F0v2A6LrlC5PPfsdaFtBw1oPDcRnOMlUNktlBQ0r
         VDqcRBevvC//l6bxf5AiHh+Np4BNePxp+2fWiNBBtVjQVXF2DPvhWFH99atlObSEg1ae
         B/uwqY1JoH6BEZcfgOy05GEhPhupuzoSfX/CNadvaHG0FpjBvK+KS4OD7G7PW6nSaCWj
         9Xrw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421810; x=1799026610; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        b=XJM7Wm84EF2+XD1aA1OD0HcFp6BVrZxgG+vfFek5FSNN70Q4oO2d8LcFhX5XCPMUeT
         wYfD99/L6nq7XrzSeojDNFAs3vEuY4dERW8p07Z7J1x8KZ7VLnd3bqTTKrtIL3WwFX2T
         FBmWdPvBow/WXfXwfyFf8Mj2MXcBVutF6gV5z5PhPbF5KsanuqJOQGh1ZZdclF045802
         s/nNAhTs1fWFcz/dmbc5wMHLtcVa1rL/6IBYLpKZsjgF20rAJQPK2C7BNbqJkKCYsXJm
         +o3J1TzKiG14v6qlSgwZuWMqlh+LjuRAZTo7oYCOc8211r5HMVkUIc0SWxLQIttJYbUe
         6gyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421810; x=1799026610;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        b=Hwm8Or/zNGnhxMhk8tI1O2cqTiWL4pGNaf2jgeIi6ZqnGrGBU5EXzp1cVjSYtM61m3
         pm2v6iO85BEsjI6hF4RdOdZGGguCGeAJpjsvg5oA84EB3yzSC8JIU9p7lhPcuHWB7HKH
         pvtj3PsuzcikjUbb3THgwqJKrIPoAFh0pYEGTq3tqd/F5FE3wP6ubkF0bg+E/j+MsJXI
         8Eu/1+2/2Ac5p/PZmew4JIVp7chaRwlcJnAB3i7DM+F2s+IIOOc+D24NSvkSpR2TI/xa
         VCZdPsVq557imW9WPhO5ZY4aEc35Q9YOQT+VwPi5W24edP0KJVIzf6xcpw3YrqWkT2OG
         cxCQ==
X-Gm-Message-State: AB4q+uHPYIa91uLp1cnejx5vp58Hm1xNcvgTCMTNyRqXf/fhc/Iqs75w
	kQZwg/umsR1klmRzld1URu67rHpnSaeaeAzg8McrsBApxHtFGdoq0hqmUwn3bdrnvsW42L/q9nE
	CkYgABPMD5OBlmOcfQ53nMGNnjwEl/R9GLce8
X-Gm-Gg: AZFdTZdugu3ChO0p/Fhx25VLSfsTxhACZQkPYgEosA+F32GUsh1Wgn5bWMPNgKPrKPv
	uOnjlmEQbvMvxPrFU2Bys4eH/OzLzZvZ1r+jyfgjPQq4mjGZBaAiasvQ6xaX4gQ/WIyU+TotQbV
	QoU6pXw0h5itd1f+xeICCySa8U3CM62/2DMSsfXl7hh0UfAKKFHcNF/Iv6MmJNU9BU2T7k5CWRY
	ajXDNZyAvzuz7ekiz2h9Y141lLosH65VrQltRok+wP3iF5f8aZ/6GmYgYAzgz1Ujw8P6H3vTuH4
	pMLzkhZToPqdHuhlVSVsyEgTcOHLtvBW3g+wqDUuccbbxOImzhIPIfKSvMQpQxlJNWBX/mSyJwU
	3ph17GCKW+5lfpCfeaYRqFuLBMrvhF1/g7HfadxKXhSx3OVZUpYjgJiAM
X-Received: by 2002:a05:690e:4084:b0:682:29ce:18c5 with SMTP id
 956f58d0204a3-68229ce27d9mr2639302d50.11.1798421810494; Sun, 27 Dec 2026
 17:36:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Drew Noel <drewmnoel@gmail.com>
Date: Sun, 27 Dec 2026 20:36:39 -0500
X-Gm-Features: Aa3M54q4WpGZc0ShRF_BZfyB4PL9DXRnT18rX8OtHJDvmwaoGhqSS5hczsCS_Ms
Message-ID: <CAF3yUvcA1-Tg7GLo1QMq_yAnh+XPu-w8K27P-AwdMi6ftoNNtw@mail.gmail.com>
Subject: [REGRESSION] mt7925e: ~100ms latency stalls with firmware 20261126113102
To: linux-mediatek@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_173652_131807_F9EFA5F6 
X-CRM114-Status: UNSURE (   4.72  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

My mt7925 wifi on my Framework 16 got noticeably slower after updating
linux-firmware from 20261124 to 20261224. About 25% of pings to my AP
take 50ms+, some at 104ms or 1000ms+ (similarly-positioned devices
average ~10ms). Almost no packet loss (about 0.1%), and nothing in
dmesg looks like a relevant error from mt7925e.

I swapped back to the previous version of the mediatek firmware, same
kernel (6.18.71-2-lts Arch + zfs), and the pings went back to about
7ms.

good: 20261016233029
bad:  20261126113102

ping -i 0.2 to the AP, 5GHz ch 40:

good:  00/225 over 50ms, avg 6ms, max 16ms
bad:   34/125 over 50ms, avg 34ms, max 209ms

The first few runs on the bad one were worse, avg around 80ms and max
over 1000ms.

Example of one of the ping sequences (in ms):

3.7 104 104 104 1.93 1.8 2.3 1.99 2.54 104 104 4.82 104 3.15 2.57

I figured it was power saving, but turning that off didn't help, and
neither did setting runtime-pm and deep-sleep to 0 in debugfs. The
downgrade did also rollback the Bluetooth 20261126113256 ->
20261016233221, so I can't definitely rule that out, but nothing was
connected to BT.

Happy to test stuff out if that helps!

Drew Noel

