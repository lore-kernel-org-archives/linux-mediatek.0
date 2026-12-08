Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25A4606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 14:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOFKfBF8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVcbhV9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=; b=hOFKfBF88Zn3wI
	mhFmTc8WSQWriAXKN+25DE92AFGvRkfQG5ZmDbxdZm5ckiK/0Is7pmikeUK8DG0uEBu8n4/F16oBC
	mCXTCE68u/co2LQyoGjkjxiqp3LpQ74Te/2P6kVizWjQSRJAMVrHAP5ZRD8KI45Mf9j+JM8g2NcQv
	YcErUQ3dIxDMTFC83ffoZuqNkSAoFxLHexL6au7PIWwVJecrXhkBevIM76N6DKGQaT99HNnaM+JwU
	ZJFPs8W6cNMTU9EDcKYdTMjKrgCRoPAT+D+RUw8eE3M2KooHFzYOc3op8EyOGEbXG0qh+j1Ul5ZvN
	6IcChAU75WJzX3WFTzoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawQC-00000009Ght-0QlM;
	Tue, 08 Dec 2026 14:44:00 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawQ5-00000009Gei-11sw
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 14:43:54 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-862aca1ed4dso336922a34.0
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 06:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796741031; cv=none;
        d=google.com; s=arc-20260327;
        b=Mnb1BFSeaqs/LZhk5V6d23SlbDgkXCONxJKS6BkZhYO994nKkgYf8uUo9NQuasVJDb
         7Is2JIf2Sxp8SPmjC091OC0ZaF7YQlZQSOn5PZJgHy8FjNynZmrrbKQZZgBuL0wF9RoR
         fA9OUX69y1SqY9vxPQPjWFVnZAUgLZP6Vw9s+frdzArxYV8QbyGPRurADOG/0pEqbm3t
         KX2h7JDzVW2yVpfDVdbkyz1eWwWgJRlLzoQfDwIhoIiqRfGGO1PmFcsrZtLtQzJBumtg
         7dp3DS5b6Mq0sTyCEs7voEb86MWtlCb9SP7WhI73N0a76k9hT4Domla2hn5PHcbmImtY
         g9Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        fh=tbLZnkWfSbPWDUPOlR5wUu4TzOOYZ/ORwdlidQdBNmE=;
        b=rTd8bi2igPpjApVQg3nQMeCqWGF7FH/gyF98+nFTn6Ff+HPCRUNYML3p6ECiZvayWI
         OIhS4WMUK3/YIQZJ9Ilal+Mzd+LMheGwfvwjGeiX/5v9PPeIeREMCsn2pzRmFTUDh2p7
         IjDtR8VHnfK4CNY4EoteNAsDNBFjipgwqgMXq1cFOak0RaH3A+5UEYlNR1R5RLNZEBAy
         /MZvj41nmNUH7qpEj1KazfJcmvcK3/aEfGGpbcyECXjDU5PhIIp8tKyXa4y5y0xO2NnM
         8WHTQUB9XSQ4jsWQmfQR6aFxBbD/fQ7ggOXLpu9eRP/Sq1vFXrtN0X0P4/iS9f87HIO8
         NQMA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796741031; x=1797345831; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=EVcbhV9u/SMs4VQTqLwnEm2BptSUjAEBiUWxFHnkt81cRo8cf+32MCfKfI7mf/U5Ov
         Q3/FWR602B7RmgUNelMoHeJkP+7WfBz4jmXbl3uBE18NbuGPs27dmWB/1BDRcA2gVT/x
         5X5pi+ECN8x9l7ETeCLctg+/KgPxsUqJ1uEDzBZwDpn2vTM0s4bSuIf1tA0H96jkkpex
         Rg+weQm6oMHQ2NM40PIbL0ymwIQJ+ndhnyZFxE33QO8wsNniaoPNNfxI//+GxHh0dx0L
         AOXePbOhWdlcr4C/2RsAu50aivxnDOAnm1rUNziM+cIL03qK/WtyoPBf04e/UArtMEYn
         02eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741031; x=1797345831;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCanpbnX3m55CgatpMrnJbaJvg6SvvXzP3G6BPJ1Z2c=;
        b=LfM04NaO3k8tTsk2t8/qKg7zK1JF+82KTCHnQN4Ob3I6+ScDqvgsP8IwoleJJELNI1
         srlPh1mXsyTe9VlUI2+ZNb13d8Mlk7dyHv62iWsLuifYC79880XUTWqh8jvTanRCJ47B
         HtS5hzAgUdOJCpnPiphEwDydtDsVQg0x5h/br/u139xd0/VDpR9WkbWWRTcDTw4uNKoQ
         uFvivxdUpXkbC9/O38qWeECI7duedk9IV8YG+kv7lfllRctarxnOzCPTNH1drqYMf6z/
         Vw7dRooeLHAccmtIJk2+gqOLlAFz2SuKueocLeVcRvBYWn6+sSj17c3Ci3XBep2/oUP9
         2/7A==
X-Forwarded-Encrypted: i=1; AL+hErHZnZSech8K7ppa7QotoEN4TUu8BgxtzYYnmbGstoU2+v4MOoHo3I6Buw6zir7qG4wqsLBGJPycUToHk3JdNw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ILNOv5nhyOIjh0Iola65dplLe5MGpy7JQuKftFjdkCvC2v88v
	phtATUmpQeeSOijA54P65c5VUsCFCGV2lJHAlgR7k9Uf3Z4usI7lvoxQJqpb8iGYAq3sW9SGjB0
	eSpWxdMcSEuOEfUohSrWgOqQQ1/4BLzA=
X-Gm-Gg: AZFdTZecvgrUiNgmfy1M8WmAvuUB+wSQcQfeNjHhzFOKO/ygZ0geZ+/ggh9Yf74M2IE
	vcyXiIaJGKONM+nPZpCKItLZKdJSVVTukqyBdF5VzjSPQbedESgkKuiAwnaFyjEMngclRawQgti
	fFr05/0PcjON9yPqp0iubakQAT4Vq1KI5KdzmRxWM7LP6XSYsPMJ/rlZXi/DlpSsrgc59a81J0G
	xqO/2fysyI2myednyI8pMvRh7WsXRHXOnMaXa6PYF6zcY8Yb5/2qedT8O5jwPRMkIWIo2CS5wYA
	hsuI8UxX2UxWgZI+RjG1OQ1Jeg2NzGOiE0hRXdmHTb9pUqjjfUz3Cnjsq3P0TJfQqJOycyv1+eI
	DgqJPU2/WqJtU3inWJvZRR4uEKBzN4trCvEU4
X-Received: by 2002:a05:6830:4c0c:b0:862:f05c:2fd with SMTP id
 46e09a7af769-863f891bad9mr12650284a34.3.1796741031085; Tue, 08 Dec 2026
 06:43:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com> <179673647489.3307.14211419385270325265@kernel.org>
In-Reply-To: <179673647489.3307.14211419385270325265@kernel.org>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 8 Dec 2026 22:43:42 +0800
X-Gm-Features: Aa3M54r8LZ1RJgz9z8tzbGEdiCKsa8mGreZ5fgJa6zpoKQxdD6lfEoAlMRVsBMU
Message-ID: <CAHGaMk9Cx39n=7Z465u7c66txmRLEU+dq+n5HaU0shXPn39VAw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064353_296190_8ED0DD71 
X-CRM114-Status: GOOD (  20.40  )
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

On Tue, Dec 8, 2026 at 9:27=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was found by Sashiko but this is reachable.
On WED v3 this could be easily triggered just by issuing SER.

>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

Tested on mt7986(WEDv2).
Don't have a WEDv3 to test.

Zhi-Jun

>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

