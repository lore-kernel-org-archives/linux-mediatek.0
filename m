Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6914606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 08:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uSKavuxZ;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=HJcgpGmf;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=nHFscEok
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FsdYNh6pi/1hEuYBsB/cuFyoa4CE0R/zzfoRa2N3QQ4=; b=uSKavuxZb1l+9N
	rmmih/4nKSN5Fzz4/KEmIfRROCIIG7svxeU+G2bNyM8xrlfYkyF0/cy84Hikd8CeC49FD0HGyh8QK
	a/bWcTiC7zI6xr+/Ybjn9LpUKsoDmc+w0f2PHMfA/CGbJGRQvELWkk0xpnwUqGrt93JjzCuwjfNtb
	vWKp9lE/w2OkN1cD8qczsmpQELHz7ymVNrMNCi8UdooVk4YPBH9cI/TcXSLXsmNHdw6p7P+8WLivo
	OPJoTD8D+BjoRP4g0GcBHqMcICpw/b13X0hgG+PETSJftSJ0VFmIstco85Hr+XWUVAArIiRxkSPUw
	GcmGPAJ/ZU7KujfJbDLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjYT7-000000011h9-2VFC;
	Fri, 01 Jan 2027 08:58:37 +0000
Received: from a27-115.smtp-out.us-west-2.amazonses.com ([54.240.27.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjYT4-000000011gj-3nr4;
	Fri, 01 Jan 2027 08:58:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798793913;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FsdYNh6pi/1hEuYBsB/cuFyoa4CE0R/zzfoRa2N3QQ4=;
	b=HJcgpGmfrVaYoeBo/qLaNJaw8ZLPvBq7cummfw1VV+gCNpZLHRyEo5z9LRM+ja/m
	mBxNxLjqB89Vw9h0WeWJr0IBPGv/NYx8dOcawDM/TjVSxOAzWiRQIDSxmf6+EEgWN7P
	9IIYDLLFNTATZGy3MgjkQ9YUqFKtbX6vwNTUZZuA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798793913;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=FsdYNh6pi/1hEuYBsB/cuFyoa4CE0R/zzfoRa2N3QQ4=;
	b=nHFscEok1FOcKACE5oe7f0ZNToGZ2Dq6zGHA6cTYpbFcc3iGHxw6aSDB5RQUBRou
	VBtpDlu0qBmji3HhSGhEM9/dw4jQmg40GVl23vJY+WMbR6SW5X3fTpAJ1TjYRthl2N/
	4HfBI5jrygOe0uktzwVT72UebWHYgvDbhSycw7A8=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lewis Lakerink <lewis@retsim.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Darren Ye <darren.ye@mediatek.com>, 
	Cyril Chao <Cyril.Chao@mediatek.com>, 
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: common: Handle a failed resume in mtk_afe_resume()
Date: Fri, 1 Jan 2027 08:58:33 +0000
Message-ID: <010101a2d078e29d-28ac24e9-dc09-4463-91a9-fbec3bcbf2a0-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294549@kernel.org>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com> <20270101-upstream-mt8196-afe-v1-1-77616eb9d3d5@retsim.com> <sashiko-outbox-294549@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.115
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_005835_005481_F1890B6B 
X-CRM114-Status: UNSURE (   9.81  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 01 Jan 2027 07:40:32 +0000, sashiko-bot@kernel.org wrote:
> Does calling pm_runtime_set_suspended() here leak the generic PM domain
> on drivers attached to a genpd, such as mt8173-afe-pcm?

From reading the code, only if nothing is playing or recording, and then
only until the AFE is next used. There's more on that in my reply to
patch 2.

> Can toggling pm_runtime_disable() and pm_runtime_enable() here race with
> a concurrent snd_pcm_open() on another stream?

In theory, but only around the moment the resume fails. Without this
patch runtime PM thinks the AFE is on until every stream is closed, so
any stream opened in that time is left with the AFE off too.

pm_runtime_set_suspended() needs runtime PM to be disabled, so I'll
leave it as it is.

Thanks,
Lewis

