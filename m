Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025C3606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 12:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5DYSGCyM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl/fnNUZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=; b=5DYSGCyMvJdz5Y
	ekuH/sI1WWhW48lcgJHn0eqDiEtHVRvIJiJsiCsrkZE23rXbHLnz8kB2r5WkfP3e55GVzHo8jfxIZ
	I2hZ1nfQ8kbdESYdjQkHcIDbe2Slbu/q5f1g1T6bQP1w1n2q99f7sxvxLMbmiyDiSoSutmsqXKhr8
	Gw2RQ38JeqBB9CC4GnkabRx2zcUO0DvlGj6COa6XqS4HSNij5VjDsj6MaiyU5TkyQ2vYKMgkKviOL
	u+6/2YBmpS+NVOiKjOuNf2GU0UqzDIoeAIVbsB9tU8fpSD2VZ5+VekDWNGV08XZDfqmdNuxQRj8Mf
	7TaAADIp0Xxp0m+e2COg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQUu-0000000HQGw-1m66;
	Sat, 26 Dec 2026 12:03:40 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQUr-0000000HQGd-1pOK
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 12:03:38 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-71ec031ae62so2202064eaf.0
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 04:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798286616; cv=none;
        d=google.com; s=arc-20260327;
        b=bLOdeDZ81ZJuSM77kUEE8D6gqBY6lIT0Y95G7Q0Wa4ma3B9F7SQLMVN6GYDFA8/CIf
         liXrMk5GRZyf1yf/sYPLyFtxEZ2XTy++L6PEVYwqyVdt6v7a6e+6ht+7no1+ZuckQ+JV
         ENbahYMMaVc9yiUeBaP7lmxTwgmE2qeCKr4aMZ9WpXlftsqy+5V6PL6+yIoBiNCMUI3D
         t1UEA2HpeiFOYpo88SUl8swGULyi5qhfRmYyYF4h8IiCXHfA+5CyXsZHikQHTF8bqBGJ
         pAMpwT9qKRDts4GjRNFBD8EqBlPsXEVh0t3GF99uM0qIN41k2lSXONJUQ8Rk5HPP3FYL
         0dRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
        fh=w0n7rP8CjPZZV9yf0W6P6didKjMpL/SDOqhvniOvhKM=;
        b=jQMZ+MGZ82XgvxjsGWPm8hvk6SH1qZbIScqiztgokpiVmPlsOuXINFua3J1/OcFtov
         mYB1ZfkNTKXkRfnKu6rAUn5sl10lD+wPiBo/FP22d0gF8Z+x7L/Pb737rZS5zoumJR9t
         aSCPBbp4U5vpSVQqH6CJbRrOyqBjsuC7Jwar9gyZ2OXth5EDDOXMO+iQdtCF63aeZijV
         b8Q4k+ZHgvRiSfU3voch1sZDvmiGyYrFnwK/i7NAb7KVoBPFY/L5TKQrve5XwQtJSkcI
         eq6JlAOrGbBGLc8yiMeYj8gNa/o+XUEECP8i+QmcWi8GJ/BYCE/ZUafzpCX6XcY8PD68
         Y4jA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286616; x=1798891416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
        b=sl/fnNUZZ+wL8MLZm4zri/0u4bdq7kAJvxeJ5HItmFUa5+kXbqtNU3stUMMGJCO0Wc
         B07EgRvn0U9tV4EMVkvoWZvm0S8MZ0J7TSK4eebpVxEbufY7RVvgc30wh2oXLYsMOa5k
         6tACPs7YW+dKfoKzhQjZUxg8NSt2Yyt16tbC1hQ0YQJ3K88uxbJ4VDADTQUmMqZ/bntf
         4fADQwXfo78KJlIIIj9qUCow0Ck7LIcCpvOB89KR4uUQu6uPF8U6WVdjb9Nx14HFLnuN
         cSnN4LyZZXeICSQwAGEZejQ5zCo8vjoWDhw7gvuEarDqgtVWJmEbDlNAZrbowSUA7YNx
         XRpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286616; x=1798891416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pk52fkHr19d7YWyg0FzWzwpezLC81V0K/yRHSruFYpI=;
        b=iqYyUW1DZ12pfOf+g8+QyF+KQJFph0VekW+UI0hk+COSPYtmcLJ9Q3Y//zgGR0/wdo
         qAtxf5zbsq2aK5lQuwtkkT4iUe/KljEoJJ5CA/d/RAGKqYtyDVF5JyY6UuLHbiR6mySI
         IzVXTo0ni+o/mzVHqiE2ciFvHQ6EtmKTf5GdsT/2UsXXpY8CugNCap8M3pNSGMca+Ajg
         NvMIWNaqZzgTirG6XDOsbceqOkKNaJclgfMpu6QTj4A7YnsnK9TfpF1gGCZ1lRxnbSEk
         iPP1DTumtYCvHmr427bdUvWm1o/jXlv2/wA5MuDu94J/l2MTYyvhaAXyKgpHwozrzD9Y
         yd5A==
X-Forwarded-Encrypted: i=1; AL+hErGMcAsc1ETTC/AMNaD2oZzsrdD0+CL9HMe00YKTaqkJCzOfLJb5NJTKrjFMv1LUgW12vgpouItJXdr6rtUGpg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFT4VkwXBabFHdvnMOWywNjk0obImn/vMZ+CT0JQRrZ7foL20gv
	ayyG5hLrJheiomAAUWX2Hb4xEwPZOlWfIMdxaOMnW31F0ZYc4pr70iwoxdTQHk8o+S/EEavT4g0
	BzuewAnXQ93h43UOjvYH0nyBigfC3OUY=
X-Gm-Gg: AZFdTZdLMUxoZTIzAujCdxSpC7RtLBsXW4p8KrkEKTeLqUlvEnIsz9C2xwZ7VpcFYMO
	qv9I5Zvt0jlD09R9s0/DKMSKdBaVfWEDDx9opSKTPhqSllo2Tj94tAdlOK5VObwpWhuGKE1jLKH
	H3MD//m1sDM6StrAnswWYPwzzXoK/7+5oXs05mxOlUJorc428xExrR8Sb5Sg7OpxKcIEh3OrALh
	7Xv31ClFzi3WKjHNhMgNg4d7ibp7mmOyOjnL8bj4OLYXFpSfZ4Txg8NtOXXrLLfn4WIYXRHQQTM
	B2524LBzGiwBblPN79KuWkoQKLjSk1poPsaptQN3Lv9ZcMDkkuvzWJWUnoeX/x8o12ucnM7LiHr
	HSCeEquAtztT9Q0U6AXGcEzqdVWqnGdyq7JNJHQyU3hARuBlGiM8AFXpnDw==
X-Received: by 2002:a05:6820:8594:20b0:71a:fa06:4dc8 with SMTP id
 006d021491bc7-73ac5fbf997mr7966146eaf.56.1798286615940; Sat, 26 Dec 2026
 04:03:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
 <20261218035631.2726025-1-yyh94306@gmail.com>
In-Reply-To: <20261218035631.2726025-1-yyh94306@gmail.com>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Sat, 26 Dec 2026 20:03:25 +0800
X-Gm-Features: Aa3M54ozRFTyV-kbKopqFXAdf9G-zydf15ePmgrarKEYrAoq8Zw1Seyb5hB9Vwc
Message-ID: <CAHGaMk9fkXjZFD6YA7zOvEfjvtk1+fzBMAQq9p-HKTJtmJ8+UQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for
 RPS and gate on NPU RX queues
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_040337_598027_BA8996AB 
X-CRM114-Status: UNSURE (   9.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:56=E2=80=AFAM Yanghan Ye <yyh94306@gmail.com> wr=
ote:
>
> Moving the queue check inside mt76_npu_check_ppe() (with
> mt76_npu_device_active() checked first) makes sense from an API
> consistency and maintainability perspective. However, I just noticed
> Felix already applied v1 in nbd168/wireless (mt76 branch, commit
> 4113079e9810), so v2 should be dropped.

It's not too late as long as Felix hasn't made a pull request includes
this patch.

Zhi-Jun

>
> Keeping the inline mt76_queue_is_npu_rx() check at the call site also
> avoids the cross-module call into mt76_npu_check_ppe() for non-NPU RX
> queues. If you or Felix still prefer moving it inside mt76_npu_check_ppe(=
),
> I can send a small follow-up patch on top of 4113079e9810.

