Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77050606A333
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 21:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NbjDLWMn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUO8Af+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mj1oX/TiOobMNlNWdLlXyOZEdC0KbSHh3rEf/ghTiXU=; b=NbjDLWMnYBl9eC
	PcKx7lZQ/vbJLimlDVtLDvBAJWMyPs0WLXuUpfpZLBUm2YDkXAWaFGk3teTYLUQe3ZXT+67jJuPaE
	tJYqwKuXJxwg5FrxDCeXua/D/pOCUQJsB3CIRzUk7TFicAiNS3nMUeLAJktmjriNi3t09a6G7maTD
	xo8wssa9umfHPJzD92dsz0O4FyHyZAyrNqebcRC7erucB7R9ACgklzlPzGbOaYaZiNAk3mUzySo7X
	ruILPTvbGsyPoKBM/uomaWhE99jlzNFDkNUuYEQ48T6uTGpr4NyTNDqOHGiBZHjr+uuwZi/DppK1r
	H/FjqvNhi/PSpNXYwEoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8sB-00000005rsR-0YMS;
	Mon, 30 Nov 2026 21:25:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8sA-00000005rrz-1Aod
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 21:25:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CE3B416BF
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 21:25:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2731F00939
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 21:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073917;
	bh=mj1oX/TiOobMNlNWdLlXyOZEdC0KbSHh3rEf/ghTiXU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YUO8Af+COyCa32Vf41efNg8wNIcoY9zy3yxbw10Khtzi9Zwt32ugHi62x4Ay/98Rz
	 KrtAGy3xiGs6WBdaEXQlFvDNz6Dll1nGEUUAtBBIJd0HLwixFGTuZ9YqySTS+DJ52e
	 txpRtu0qbSMSauLmwYUaZUaM3oGhSzQOvAxBMOihFnlVihB8+vbq8wPjNIqvtw5Ri2
	 +koZ31a6xLrhZpALu5sKeYmjUU9sSuEDRThK4mUdgV71Wi08sv9EKJVrYN9AhYJ5ly
	 6WlkKigmtvDa9pdBtOX7taZJmZrfLZ9NzAshsFqZKdVjv4BEwCFUE74uBScFCdpmBw
	 YN1AzR6eTIcjg==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so92135341fa.3
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 13:25:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGROmqhAaBaH/uad2TeKA45QXb+lN3Z04HUSlq6ar0m1gxMG2OB1kpMJL8uAf2GqwYmNvR9Vx1Cqmo2Q8AGg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+M8ISTQ3Dt/RjQihQOvlQyi1OjB+6GHJoOufaPjqb98IjyNvHH
	nzp0rFemLPF4YiQGcZRmRCbwi7UJYOebfPJcy/nQUQ4mVc1m4xnA3BF1EXv+BI+s4UbTGLZtKM/
	vz3QxzwVq1VQBrfh37f/jk2CKNfgztpQ=
X-Received: by 2002:a05:6512:39cf:b0:5c0:1796:686 with SMTP id
 2adb3069b0e04-5c1bc716f16mr11733216e87.4.1796073916049; Mon, 30 Nov 2026
 13:25:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:25:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
X-Gm-Features: Aa3M54rb5gEvpxVZ4iT6I4Po-HIMIPK21CFT8anQR78Hc7rC-KFnMgrVLC6O7YU
Message-ID: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix bias readback in airoha_pinconf_get()
To: Vikrant Yadav <vikrantyadav4802@gmail.com>, John Crispin <john@phrozen.org>
Cc: lorenzo@kernel.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vikrankt,

On Fri, Oct 23, 2026 at 7:57=E2=80=AFPM Vikrant Yadav
<vikrantyadav4802@gmail.com> wrote:

> In airoha_pinconf_get(), the last branch of bias check
> "else if (pull_up || pull_down)", has no check on the requested
> parameter. It was meant to reject PIN_CONFIG_BIAS_DISABLE when a pull
> is enabled, but it also runs for PIN_CONFIG_BIAS_PULL_UP and
> PIN_CONFIG_BIAS_PULL_DOWN. When the pin really has that pull set, the
> earlier PULL_UP/PULL_DOWN checks do not reject it, so the execution
> reaches this branch, which returns -EINVAL. Reading back a pull-up or
> pull-down therefore always fails.
>
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>

Patch applied, also looped in John if he has time to take a glance
at it if something would be off.

Yours,
Linus Walleij

