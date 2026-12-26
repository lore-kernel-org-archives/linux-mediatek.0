Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649FA606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 08:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/wtfVoQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=treYdCEp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=; b=u/wtfVoQ74evhAhdMGvoZWdhZx
	BxEx/GuIMd15PDmFJyaDSOxW6YftEsQtd/dsINDtg+Ii5zYykYlw+EX391SrBjgZuxvpKPtoj0JzN
	T4gL8OOw+NmesPCL12oz+6WadkseP0rh0Q7jBOdZ1apUA32PbYyNfapZctewu40bAaQq12TzzN0jS
	bi+ugSylxCkMg0zlw1LnPBVxrLoKga2c0enDFkQ8eCSMBcOeMxj4P141ll48MJU/1sRSr6NZhifOB
	UkJPZgZFoDpNJ61V/zOE3K/bSbwunog7eBAlRdffomz3LP37bnrwGlDxzhckRyZlPAQ4ei3+xwvm6
	THW0RJfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN67-0000000HB6C-0u7t;
	Sat, 26 Dec 2026 08:25:51 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN62-0000000HB3L-2Uvn
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:48 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f71743cfafso23972705ad.1
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 00:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273545; x=1798878345; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=treYdCEpeGi5yain5Hv2vpE8uP3dDBhJaMyAJJVy8wlbVjkysERwu9ZWlr9L0aUPd2
         8qRuP9mRb0nkIG53lO+bsIkfqBNt2BEaPUmfsNGgVb78y5KMZG7C9ciUpMrdEWo5BlYx
         XbeYKlQ7oMJQDNltPkdVxTf9rshL1/+ap+B9Uc6nf9mynFdGB8uTv6pC7CIaV/Ac8ixb
         he77aVhBCXU5aVCeu7n2UvX4fJLGD9x84VqzHxEvdz89M1ycZF2NezYbuitMeGnT5OQt
         MDMyWP68e2fmbVwJbmwviy7oXK3wIygjH/oprbk8FHmC42rB9bbJTilvRB/W1eXHhXXh
         vndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273545; x=1798878345;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=dn+vFmwCD3ex891WP6jSSN2BkQAQu/5Y1tmb3IjOtDSjOaqB358/JEUfrA3k0irBJE
         qv0s3wKbT9pv1IPouXLL+d9lQwyK3HWkJyfuQ0qKhejZLeRKFHhl+nv/Fx8YGJBSKi5C
         BUGbS4R9vNWNZYDAUm9g9ues3h81arqj9uvTLVJLjI4AV7t/Jab4zAGxsf0RPrTJR+Dn
         12wtF0SPEiO45XiX3G4wzAqrGeIzgB/9HJBSiiooD9vT6szPMeCwatsF+aXXL8UCDLvL
         gkcwZcm38HazFDxqjlUYzxfc0Km5kbies2H2TKcbH13W8DAjanMWgNnXiB233Zib3WLk
         EbKw==
X-Forwarded-Encrypted: i=1; AL+hErHahTJwF9VAH/WBIdHaMnnLK2D2ejZ/Wg3D3DhOjvQXsuqQgIeghz85KE2MlkhOrWlfhcwpiFsCynxkIhEGlw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJ8U3kniQhpdhgiZenWIp/6YMpbjJLAhTanFXRVqkjLGmKkxUl
	ITK6xlGqyQa+7gRfWJyO90NlcN01Ahr73jZSLqlLegI4vlWtfKwnUcxK
X-Gm-Gg: AZFdTZf2bnbctyUwWM1BU4AU8DHdsdDndQlL9GHxvU4CYHimkfxJFE6EIL6YiJKPSOV
	Jf89gkJbUcCNxcaC9m1LZM7jw8Wvmyxbo4QoA8KW2W3zF1Tj+427bErvWy4GklZdHGtjd3nTlkP
	sXC6V7L2/VmtpuQyzn3RpdQHbAcwJfyti1M56CJQTnk0hP+BpqfqDQJeB57jllYzINcAZdYfEmB
	KfZUrZwNG3ClsCBw9/awcVmm/nJGv0UhsckrzYt7NPs26sG3zA19253Y5GEB+dFD+HiDFYYzY+N
	/DvGEBoOHj45h8BWAS0RKnevCiIQmMxAOzooBgDUS8RVdseE3FiE7u+Dbj8Nthh13AwXSxjl/YO
	0+du3I7skJr971/2xlMFJVbo8AC41Kdi9m3A0GXAOSYaskLaI0Gi5bjOEpjXrx2YBHQ3l9dQRs+
	rZT93T4fwLHPR40xf5uJlmy9gbnC04aljxPid891JQKZN7EU4kRSc69zbpuMxBZRzxCVRXQXTtf
	Iys0zUI9wS+eNlqaflIUK98AuqGKf6HTJ4hbV8Z/sqHxXd9sbQV7K3VAQKeDyy83vuZ7thm6vYD
	grIk5TFTN3zRAN4Tvc7EsBY3RXDAZYWK7zdHiJGxxB38hXrkr3nJL2tAe+S4xBVw5GxcHwVgf8L
	/6lxKzWArMCl1E5j4r9J9voXIFwfm0Zdxr+3SORSZClrVQidrvQksW+/pVFUWjoXdGPrvWE8HMH
	jRJcJ5InEF6nXOYngxHod0ZKsKtqb+HdXDdjXAG9Pp
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f77228eb5cmr126087005ad.10.1798273545324;
        Sat, 26 Dec 2026 00:25:45 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (cm-110-169-31-154.revip16.asianet.co.th. [110.169.31.154])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm69622685ad.5.2026.12.26.00.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:44 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
In-Reply-To: <179805380349.962067.12850616260889876947.b4-review@b4>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
 <179805380349.962067.12850616260889876947.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:25:38 +0700
Message-ID: <179827353827.71063.3096957111192100203@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002546_691770_45D2600E 
X-CRM114-Status: UNSURE (   8.61  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Wed, Dec 23, 2026 at 07:23:23PM +0000, Mark Brown wrote:
> 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
> 	bt_stream->substream = NULL;
> 	return 0;
> }
>
> What stops control writes scheduling more work between the sync and the
> stream reset?

Nothing at the moment. btcvsd_loopback_set() calls
mtk_btcvsd_snd_set_state() without locking against open/close, and
clearing loopback puts both tx and rx into BT_SCO_STATE_RUNNING even if
a stream is closing or already closed.

I already sent v2 [1] dropping patch 1/2, though this close() change
stayed the same as v2 3/3 and still has that race. In v3 I'll serialize
open/close/prepare and btcvsd_loopback_set() with a mutex, keep closed
streams idle when loopback is cleared, and update state directly in
trigger() instead of calling mtk_btcvsd_snd_set_state().

[1] https://lore.kernel.org/r/20261217140017.38344-1-iasnezhkov@gmail.com

Thanks,
Ilia

