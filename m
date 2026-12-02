Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B4F606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 04:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f2fo8Gs0;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DCzIY5/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=; b=f2fo8Gs0kbxAmd
	Al44tt8kPipN7QaqerqdxcwBJqyQDgqhh4mROI9LDxEOMxf3QVc/h3cauPzQWnN08n9p7bXqjg/Ux
	PvVyzVkREL9ZtDZ5qAsbVtixiD1CCw8Ym2qy2iRV2cYNbhPakJQB5d1YS/KeNWTaR97lGq19T7d06
	woIcCmjsJyDSrahchLcPMkp0SfvcZ14v7YueZfTGZ4OUh08Ly+r98if0VPE4p0QU7m9aQokQWzWHn
	Rv4HasKXt5fOAIMFCR1Ts4BDS3dL8SXg6qf97RYJOwmOwuzVNaA7Vws8CTOKd9rbPvhYeRaXJ1wLg
	VUZo6II/SM3SqBG0tEMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbqP-0000000ABK7-3s8B;
	Wed, 02 Dec 2026 04:21:25 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbqK-0000000ABJB-2AvR
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 04:21:24 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso6345625a12.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 20:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796185279; x=1796790079; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=DCzIY5/f6UU1HMx/Lqrh8vAMqOIeol3GiqCSO59WMkqgQEUgbJC2U16zsstt7ZmpNP
         qvCldejfFDSg66yvXmv7EBAivaAkti5aNJ8U5B1HxtQXV9Rx3/6IFrehdIrsG6WDqOwW
         eE+bv4CL4qVfDOLWfPbADtZCR2xs4eGwGlu6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185279; x=1796790079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=dJ8xCPTvYfw6oqTQWKmjBV6qNmZkHWxqJHM3Z9/qhfwryYWJVhIyc0XsFOrb40GetB
         UEnMV3tDmaQhjKXdbqLVZGhk1AFJsY/iAhAmgdY3AZZvgeYWmJPa3G8wQeL1byMKShF3
         MIrqT4Fr4uiUM1N7YXpvoi4XPZO4TPqP+uYtBipZhCipIp7mUuR/GLUPFujbXpTdMFZk
         AnV1r1T5Z4ypUYEZ1hfiYW8T1E1DkXNTVAzg9V7SgQlEgkGodj4SXE4icseCzT5MNn/K
         yEaKKxT7mcwJjEH/cHhhR8OWWyjJEXJhQQ7BGPtoArwgnNVaWoNbTjABZa12UEv6V9Nz
         c+NQ==
X-Forwarded-Encrypted: i=1; AL+hErFpDTKkx1E6HIuOB8d3vJSSHrRGrQUKrXwIfl2EQPyn3Y+Wnr0h5uTSa12jfWEK8DXgtG9wdVbVj66kOW8bAw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8NA6mzxgcCu0Ja19dd/QvwHkhtan0gb3Fo67GuflVBLSw+4S2D
	992SvR1vQa+b8WR3tUo7yiDDbtrA/QxzVSZ1LXHTU8yqtDaTlG+DKFLg+CroVC0oF9DBE7KexuJ
	RAy8=
X-Gm-Gg: AZFdTZftP+OvTCHOZcXPlF744X17Of7tYl7Bv/+mxXi2dGuPJ4HfthofAy/EIgxUaIR
	GfBSfZAWD1hR/UtIxhGuuhH4oQdPtpS3Ab0h1mhc/EY+ukWp790JpJBBRS7zv7Fk1CU7kQcMbsq
	PpW0ZLcD14DW+/NhukFkys0DHxUWz5DCC5ljNU8dEV94jxp53Xw5JvsHR4gQFU4YuX51ZOmNlc0
	sGQXowVf9ExhImedCjYCmHhhhn+6vSpQHL/yXpHksX5qi4Gh3ncaVyq4SL32Rt9ryv67+zlQKV+
	JVaesAvn0HQPYEgPh4AtXS659XONVvHPfmEEOxKiavrInD2wUHVMkv0RCkpPhSZSeP3O714nuu3
	+kZm+QgQ3LiSIzsPuQGBX6+frCNLZtRNPpr5E79u8KMpbc7FuMpUaEy49cvpa1evFo4SrKo3Bsu
	4TZc1TijEar96qBSiycr/E4it6msaqjSbf/7hJiql+aOpO3CO9f35sF93o0hQBC9PaDgJWwPrkO
	60cgOKzgHxeCi7naeA0PGgv+9yj8nbRxmqtAyx1yGHZdEb5KERnts4+KXkjpEe8fR/bqFXKVG9X
	esAtdS2LmcxlcNhp/kwKtAvMDecwdpGVLJd7pa6oOnr6suXurvQO8uuulhhDxX9wCw==
X-Received: by 2002:a17:90b:5350:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b41c8fe153mr36897301a91.23.1796185279445;
        Tue, 01 Dec 2026 20:21:19 -0800 (PST)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com. [74.125.82.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm30153495a91.2.2026.12.01.20.21.18
        for <linux-mediatek@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:21:18 -0800 (PST)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8002890eec.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 20:21:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHzaW6gVOjm4AHGPacZM885/xc4Re9nzeu8z/YzLC8Y7ricpzV+UlrGurA3NUb54TqZsnw7jab4mjYKqIgAQ==@lists.infradead.org
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id
 5a478bee46e88-38570a3717dmr45238671eec.24.1796185277155; Tue, 01 Dec 2026
 20:21:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com> <20261201112707.644513-2-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112707.644513-2-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:20:38 +0800
X-Gmail-Original-Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
X-Gm-Features: Aa3M54pyJorkQXbHYK8AAg-inN56YZWVjNlmKJ-osEY-hKYAcMm6T0MVjLCABKo
Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error
 resume address
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, 
	Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, 
	Chen-yu Tsai <wenst@chromium.org>, Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_202120_586909_E756EF66 
X-CRM114-Status: GOOD (  12.13  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 7:27=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> After an error, cmdq_task_handle_error() moves the thread PC to the
> next task with next_task->pa_base >> shift. All other writes of a task
> address to CMDQ_THR_CURR_ADDR go through cmdq_convert_gce_addr(), which
> also adds mminfra_offset. On SoCs with a non-zero mminfra_offset (e.g.
> MT8196, SZ_2G), the thread resumes from the wrong PC after an error.
>
> Use cmdq_convert_gce_addr() here as well.
>
> Fixes: ddb5d0c941c6 ("mailbox: mtk-cmdq: Add mminfra_offset configuration=
 for DRAM transaction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/mailbox/mtk-cmdq-mailbox.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Fei Shao <fshao@chromium.org>

