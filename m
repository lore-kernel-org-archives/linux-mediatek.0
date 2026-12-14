Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD139606A32C
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JasG7RqU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG9vAXy9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=; b=JasG7RqUhmVI504da2Cbfa2cBc
	zauZZAd/48PBKImCGRbVQbQ7JVgvVCrpPUeJ5ID0rOptWxzNh5FskyX5gUmi76tmrwNpT5bpwQOta
	O/f9ZSbEOlbN5PMhppcASjOrBn3if7F1k0bAd89mVVd6l1vxjEdeEk2Bav1RK131qolvqK6b9hdYc
	8jgXkOk8D677GhTJrw8x+IZyHz9T70DHXgE7JkCIKY173iJRf50qpo5hAPBk2M/9vtfgVX3qaCKW5
	3L/SVw7yrXuRpqqDVNRpTuMhZOnhvutDHMhydiY2wwE0KfV68Wao+l5ggOhzAGtr9+RlWTAHCkcSr
	WTW9ho/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvW7-00000005zDC-2bAp;
	Mon, 14 Dec 2026 02:10:19 +0000
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvW4-00000005zB3-0p4h
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:18 +0000
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-71bec1453ddso3239336eaf.1
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 18:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214215; x=1797819015; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
        b=zG9vAXy9JVPNIrFA0cFdpAzjnZxwz84mVAlTDbS2IFJyFZW44kVTxSG9GFeWyd7fP5
         KORrwOqyCMApC4R9+ZGJz+dwhxRLR78cgx0JUHYCLLGiDiHlHsnDRvYx+62zEkFSFtPV
         zFhIyCGDMcSXJU5N4vjwKOSS4hr3dbQcs+dOeJuvOKHnYrISqbsgACp14ddMUNv8WHsG
         1hd7+2CqCiHBAIXhSlopVwfX2QAJ2pZ3Ah0Fcfv+dAWVWu6eZ5UEXj0FXZfsHHj5bHlf
         dydlyDGs79yPDbapsa9MkTFThCROB/RnmjaX26c+tjJ4sZsR+4TZFayWj8Canc0/7Y13
         TK7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214215; x=1797819015;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
        b=CIrJ+auDtYlC4zTuDC7ttlV4bYbD+Jt+fwYFBSlH/LZ/AdsO/c82iI13m+lX26c5EE
         qllfOFLIXfw/kXxOTNhVew4WZ7Ud2tyhNy/FbROjeCCwwPwPEssCG65ltByBEIbGk6gC
         NKqmHLr/7JhOO5HcOcgfzkprfZSueQhT/LCveDwUwvEE/3VMIDkLDEKX1pGdYgW8HgVJ
         rTErNaZsrAq5b3tw2LWXGkZYk9S834FkSuDen9hCRAFTQ8V2IuhJcb9L5k1fSgTUvwGR
         2fC2/2cgdnQKuNVGCYCOpW6YyLsc5Lw4873OcduIuJGP1MITJPzSKyL9KEEmFpp5gLWb
         t3tQ==
X-Forwarded-Encrypted: i=1; AL+hErEfrZ5q2XlV6M/vG8fXuIiPnHl3H4wXtn8zaZbJ/3NbnIURDvrx9WpLIkJ2oxhX9nqjohx41cG32mw6MdsPew==@lists.infradead.org
X-Gm-Message-State: APuU4Z/V3dsS+MOhcuTtXgAdLFax1vE3poG28pHNgyqgEw9kTgFEkaq7
	AurjM3/QeLW/oZe1qEEsjBnhzHs/WxvFwWb7RkHih533IEV3wkrXMcKt
X-Gm-Gg: AZFdTZepNKItXh3QPUDgvRWJKgR2IAfTDg1Ffqwf0I6SNAo4VTIZhjPEt7h4XmXtqVk
	T6Iyf9lomiDRNgCiztQL16rErZ96ztLChTVQ2cf+M1S7W1lP7G8hp1glLJCqwenBsglnRYaaIrr
	oTG5KZBd/wLxlnDFVdANzMEJ6iOZmmh9JC57jB6brpNP/OmaO3Z0qXlpCsmFSoSPBzqC9GjCLye
	thKxi1JagaW/hTmxNTWAJruGWBsGJo9LnUrx8pOR2zTbFt6C9IskwSuSv32Et24Uk5JJqyoXBy0
	kr6nEH+Z9E7d7kpbsXHExG+yrHkQ9mHcDYRiaGad4aQYDZWBSl0uqs/ksCaA/09c7Dn7GeVIQEv
	Ni9Vy9K0+2/kF8cfylbHRaZ+D3v8yR7XWE6UuVuBimzlZWMIwmfwDlaVtC7cni+3JUz48YDqndq
	TqQcCq+XPWUbSOcZnNwaeHYHKiX9ymhvAa6ctJGIW6ZiPa6O5Ca65lx8o5g20mQS3G+e6WTg1qF
	UaN2Y661/9SVB18EHiz0vpl4KJL7vfKw1b4Ycs2tmLhZEJsrmkruBk1feZCiTvXFzCErayxEpwW
	P9iLPRiU7+Eqz7F4TAbHY8rPT77vRZJdV9nGnqbza+oYLWPFiCon8GPeTepULihM/hMxovz/bGY
	RE9ifl3kJqynqX7ZinLZvYqpAXctRkA==
X-Received: by 2002:a05:6820:a09:b0:70a:4053:52d5 with SMTP id 006d021491bc7-71c621cd40bmr5443041eaf.10.1797214215101;
        Sun, 13 Dec 2026 18:10:15 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm6366938eaf.3.2026.12.13.18.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:14 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Subject: Re: [PATCH 0/2] mailbox: mtk-cmdq: Fix error resume address and early task completion
Date: Sun, 13 Dec 2026 21:10:12 -0500
Message-ID: <20261214021012.2367474-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181016_246548_238DA17C 
X-CRM114-Status: UNSURE (   4.31  )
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
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Project_Global_Chrome_Upstream_Group@mediatek.com, Zi-Hao Huang <zi-hao.huang@mediatek.com>, linux-kernel@vger.kernel.org, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, Chen-yu Tsai <wenst@chromium.org>, Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error resume address
      commit: 5a131f7354f1
[2/2] mailbox: mtk-cmdq: Wait for GCE to take the chained jump
      commit: 57d326fdf9a7

Best regards,
Jassi

