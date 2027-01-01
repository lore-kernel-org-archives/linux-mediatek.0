Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108BB606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 08:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nrguwYsc;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=d6HKtT+M;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=lU897yAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EUktq6cOSB1bOBAxcOqPsWsRnjR540qF7sSlbWGTvnI=; b=nrguwYsc7S8Fm4
	Glo8bHgAi2Bv88Tha23iM7rGieAgnIl2neOcski8oNuF40ZPMhWIGlfe//RcfULZ75EWi1hT6ePYB
	48OFjODPBbQFZg0DNnOzr7xLbzI9jpE6aqTC0ge4+eLg6NtFZogDGOkrntb8jwKYyMxQGHWF0qF9g
	LVM/1qEWVCgsfZwfYBpiA0ZWZ6T7jqQZ8+mCF1dnLlJYnmUkfgI2bCBzOR12EZyw8drPAqigKcFa2
	y0zkDiO5+gKIUxRAwljYv4hvbobPXC7EIsDNF8u+aUj6OQeQs/lzN6R1G18XmWaSykzJNd+mFHM9U
	Dj3x8EmyqRZcK+Y/jGnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjYTC-000000011jo-3ICA;
	Fri, 01 Jan 2027 08:58:42 +0000
Received: from a27-38.smtp-out.us-west-2.amazonses.com ([54.240.27.38])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjYTA-000000011ht-0aXL;
	Fri, 01 Jan 2027 08:58:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798793918;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EUktq6cOSB1bOBAxcOqPsWsRnjR540qF7sSlbWGTvnI=;
	b=d6HKtT+MrE+aZa/mXw8Ph6twc0fml0N7JK6Gf3pgLsuHR7U8mQ8+bWCkvVpG/M9i
	Ao6xFHSjulOjGQ/JpRnhoBQ/A/6BkPr6e/je0BS092QHpe6VfKKRPIXk25CRBFtRbCp
	sxldfdgXFlqUgx2o/f6xFdB3EPg+sdHwpAlh6mwE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798793918;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=EUktq6cOSB1bOBAxcOqPsWsRnjR540qF7sSlbWGTvnI=;
	b=lU897yAtuqvRjc/jizFrjgX2k77pLXKSb3as3BGOwBpHemKosWnioCpIydnFAwf9
	kxtbLrLA6vczzBqXVAI8LUpLuRwajdrldFkO2Z0HuD+aoVU0HHSVa5O0BhlzB3CWAZX
	yUDeyQXSSjb+cCBWoDQoSXg62tLso2QCIV1aXClQ=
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
Subject: Re: [PATCH 2/2] ASoC: mediatek: mt8196: Turn off the AFE in system sleep
Date: Fri, 1 Jan 2027 08:58:38 +0000
Message-ID: <010101a2d078f8f1-9fd19cd0-66ba-4ea5-a866-ddcb7f4aa367-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294548@kernel.org>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com> <20270101-upstream-mt8196-afe-v1-2-77616eb9d3d5@retsim.com> <sashiko-outbox-294548@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.38
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_005840_207893_CB2652C5 
X-CRM114-Status: GOOD (  17.78  )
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

On Fri, 01 Jan 2027 07:40:12 +0000, sashiko-bot@kernel.org wrote:
> Can mtk_afe_suspend() and mtk_afe_resume() race with runtime PM here?

Yes. I can't hit it normally on my MT8196 Chromebook, but it does happen
if I use a test module to leave the AFE on with no stream open, and hold
up the card's resume work for 500 ms. The clocks are disabled twice, and
the next time the Chromebook sleeps with a stream open the AFE stays on,
because afe->suspended is still set.

In v2 I'll hold a runtime PM reference from mtk_afe_suspend() to
mtk_afe_resume(). I tried that, and it passes the same test.
mtk_afe_suspend() will also do nothing unless the AFE is active, which
should cover the race on the suspend side, but I haven't tested that
one.

I don't think the race can happen the way it's described here though, by
closing a stream within pmdown_time. The in-tree cards that use these
helpers only have DPCM links, and those send the stop event as soon as
the stream is closed. I tried it with a headphone link that has the
default 5 second pmdown_time, and the AFE was off as soon as I closed
the stream.

> Does a failed mtk_afe_resume() cause an unbalanced clk_disable_unprepare() on
> the APLL clocks?

Yes, those are the APLL warnings I mentioned in the cover letter. From
reading the code, it isn't specific to system sleep. The same thing
would happen whenever mtk_apll_event() fails to turn the APLL on, so
I'll leave it out of this series.

> Could a failed mtk_afe_resume() leak MT8196_POWER_DOMAIN_AUDIO in the
> powered-on state?

Only if nothing is playing or recording, and then only until the AFE is
next used. Otherwise DAPM tries to resume the AFE again straight away,
and if that fails too, genpd_runtime_resume() turns the domain off. With
a stream playing, I made the resume fail just once, and then every time
in another sleep. The domain was off after the stream was gone in both
cases.

I don't think it's worth handling when nothing is playing or recording,
since the resume has already failed by then.

I'll wait for other feedback before I send v2.

Thanks,
Lewis

