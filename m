Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F478606A6A5
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLCfG2NY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3+ggZhP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xRT5RjS1OGXs2cIZYtqCjva4Eky9c/fkKHQBi/I60G8=; b=jLCfG2NY+Lu2yKOWRfEaDF18BG
	gQI7OGkOhBAMSqABPdyOEYO6mE5VqftIm5tHL8lClrqsQ92OfyhPOzvmGA6bNrY12wIIuqbbYQHVo
	TyQETl5MedM71s2efHPbViUTTNG2fQCdScP89cNEpqBhKKfF+isORYvWkTFYQMptpE+Y07e0O/YNZ
	v4P83VGkrN9W7xJs/d5RYXyCCjyr8ddbh7st6obL6HLZDFZBpOpKbSAooGXzdr70wDDGbgFcJSCYD
	f2EXzmdl+7do3jKXhDYCNcRfxweK1jhlfNZ6VuQm7JJ9Ll8WykoetW//iL2yUL0KYs2+Nkf9nHaWl
	owjA9Ivg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeR-0000000CzvP-06su;
	Wed, 09 Dec 2026 18:44:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeM-0000000CzrP-2m9h;
	Wed, 09 Dec 2026 18:44:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2215A61863;
	Wed,  9 Dec 2026 18:44:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B591F1F00A1F;
	Wed,  9 Dec 2026 18:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841861;
	bh=xRT5RjS1OGXs2cIZYtqCjva4Eky9c/fkKHQBi/I60G8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B3+ggZhPuTERFYh/hbkX2hNLAcnW+gaiRtbPohHRQLwX55xdSlcqSm5fzkEhJEBSx
	 sFyl5y1oRix70CORsVcL5g+wDnDiRwrGtysIMx8Yrhfzpr2EKrjvrdte0xTqJNbiHs
	 20B5hMw51L8Rc5q1QGL2pW266KsVFVfWqZ9JJFohcML+RwjBsdgeTXa7z0KQnKiCs8
	 T+hvz9ROr58J/6V9IRhaNpS2+or4x2lredT4yliwFhnHuqTcZWuO0jJmffBgj2lJmW
	 si5nRXjyKjJTamTPSLaM6DBTQXfOoqi0DZs1LBfI5YhQoNT+uQOhjqZLkxIOoV0ZPt
	 otjYUqDNCpAWQ==
Subject: Re: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL()
 for the required clocks
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:20 +0000
Message-ID: <179684186027.3148.6636535408463402133@kernel.org>
In-Reply-To: <20261205172152.3142989-8-hjf3108@gmail.com>
References: <20261205172152.3142989-8-hjf3108@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says this change only prepares for RT3883.

--

net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks

This commit changes the required_clks test in mtk_probe() from BIT(i) to
BIT_ULL(i) to match the u64 type of required_clks. The commit message
describes it as preparation for RT3883, which requires the fe clock.

> net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
>
> Prepare for RT3883, which requires the fe clock.
>
> required_clks is a u64, but mtk_probe() tests it with BIT().
> With fe (11) required, along with top_netsys_warp_sel (43),
> the probe fails.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 4099d7c426eb8..83a829bfa0ac6 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
>  				err = -EPROBE_DEFER;
>  				goto err_wed_exit;
>  			}
> -			if (eth->soc->required_clks & BIT(i)) {
> +			if (eth->soc->required_clks & BIT_ULL(i)) {

[Severity: Medium]
The code change looks right. Does the commit message undersell what it
fixes, though?

The clock loop in mtk_probe() runs i up to MTK_CLK_MAX - 1, which is 43.
BIT(i) expands to 1UL << i, so on 32-bit kernels any i >= 32 is an
out-of-range shift.

This already happens on mainline 32-bit ARM SoCs. MT7623 and MT7629 have a
non-zero required_clks (MT7623_CLKS_BITMAP and MT7629_CLKS_BITMAP). Their
device trees provide none of the MTK_CLK_TOP_* clocks at indices 32-43. For
example, mt7623.dtsi only has:

    clock-names = "ethif", "esw", "gp1", "gp2", "trgpll";

On every probe of those boards, devm_clk_get() fails for the missing
optional clocks. The test is then evaluated with BIT(32) through BIT(43).
With CONFIG_UBSAN_SHIFT this should produce shift-out-of-bounds reports.

The explanation in the commit message also looks a bit misleading:

    With fe (11) required, along with top_netsys_warp_sel (43),
    the probe fails.

top_netsys_warp_sel is not required on RT3883. The failure seems to come
from clock 43 being absent: MIPS32 masks the shift count to 5 bits, so
BIT(43) aliases to BIT(11), which is MTK_CLK_FE. Could the message say that
instead?

The oversized shift became reachable when MT7988 support raised
MTK_CLK_MAX above 32. Before that, commit c75e416ccfd2 ("net: ethernet:
mtk_eth_soc: convert clock bitmap to u64") had converted required_clks and
the *_CLKS_BITMAP definitions to u64 and BIT_ULL(), but left this BIT(i)
test as it was.

Since existing 32-bit platforms are affected, could this get a Fixes: tag
and go to net as a standalone fix? Something like:

    Fixes: 445eb6448ed3 ("net: ethernet: mtk_eth_soc: add basic support for MT7988 SoC")

>  				dev_err(&pdev->dev, "clock %s not found\n",
>  					mtk_clks_source_name[i]);
>  				err = -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com

